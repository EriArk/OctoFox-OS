"""Window identities come from the current Sway instance, including XWayland."""
import json
import os
import select
import subprocess

SHELL_APP = 'org.traineros.TrainerOS'


def views(node):
    if node.get('app_id') or node.get('window'):
        yield node
    for child in node.get('nodes', []) + node.get('floating_nodes', []):
        yield from views(child)


class SwayWorkspace:
    def __init__(self):
        self.events = subprocess.Popen(
            ['swaymsg', '-m', '-r', '-t', 'subscribe', '["window","workspace","output"]'],
            stdout=subprocess.PIPE)
        self.snapshot = None

    def all(self):
        if select.select([self.events.stdout], [], [], 0)[0]:
            if not os.read(self.events.stdout.fileno(), 65536):
                raise RuntimeError('Desktop window connection closed.')
            self.snapshot = None
        if self.snapshot is None:
            data = subprocess.check_output(['swaymsg', '-r', '-t', 'get_tree'], timeout=3)
            self.snapshot = {v['id']: v for v in views(json.loads(data))}
        return self.snapshot

    def request(self, window, action):
        if window not in self.all():
            raise ValueError('That window has closed.')
        reply = subprocess.run(['swaymsg', '-r', '--', f'[con_id={int(window)}] {action}'],
                               stdout=subprocess.PIPE, timeout=3)
        if reply.returncode or not all(item.get('success') for item in json.loads(reply.stdout)):
            raise ValueError('The compositor could not change this window.')
        self.snapshot = None

    def disconnect(self):
        self.events.terminate()
        self.events.wait(timeout=3)
