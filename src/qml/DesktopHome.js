// Ordered footprints are persistent. Coordinates belong to the current viewport.
function arrange(items, columns) {
    const occupied = [], result = []
    for (const item of items) {
        const w = Math.min(columns,item.w), h = item.h
        let cell = 0
        for (;; ++cell) {
            const x = cell % columns, y = Math.floor(cell / columns)
            if (x + w > columns) continue
            let free = true
            for (let j=0; j<h && free; ++j)
                for (let i=0; i<w; ++i)
                    if (occupied[(y+j)*columns+x+i]) { free=false; break }
            if (!free) continue
            for (let j=0; j<h; ++j)
                for (let i=0; i<w; ++i) occupied[(y+j)*columns+x+i]=true
            result.push({item:item,x:x,y:y,w:w,h:h})
            break
        }
    }
    return result
}
function neighbor(layout, id, dx, dy) {
    const from=layout.find(p=>p.item.id===id)
    if (!from) return layout.length ? layout[0].item.id : ""
    let best=id, score=Infinity
    for (const p of layout) {
        const x=p.x+p.w/2-from.x-from.w/2, y=p.y+p.h/2-from.y-from.h/2
        const forward=x*dx+y*dy, side=Math.abs(x*dy-y*dx)
        if (forward<=0) continue
        const distance=forward+side*4
        if (distance<score) { best=p.item.id; score=distance }
    }
    return best
}
