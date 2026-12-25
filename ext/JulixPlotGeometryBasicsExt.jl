# Meshes of GeometryBasics, which is what MeshIO gives for a file through FileIO's `load`: `mesh(load("arm.stl"))`.
module JulixPlotGeometryBasicsExt

using GeometryBasics: AbstractMesh, Point, TriangleFace, decompose
using JulixPlot: JulixPlot, RGBAf

function JulixPlot.mesh_parts(m::AbstractMesh{D}) where {D}
    points = decompose(Point{D, Float64}, m)
    triangles = decompose(TriangleFace{Int}, m)
    vertices = Float64[p[k] for p in points, k in 1:D]
    faces = Int[t[k] for t in triangles, k in 1:3]
    return (; vertices, faces, colors = colors(m, length(points)))
end

"""The colours a file gives its vertices (MeshIO: three or four numbers each), or `nothing`."""
function colors(m::AbstractMesh, n::Int)
    hasproperty(m, :color) || return nothing
    c = m.color
    (c isa AbstractVector && length(c) == n && all(v -> length(v) in (3, 4), c)) || return nothing
    return [RGBAf(v...) for v in c]
end

end
