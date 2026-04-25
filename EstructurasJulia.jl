# =========================
# STRUCT
# =========================
mutable struct Usuario
    nombre::String
    edad::Int
end

# =========================
# DICT
# =========================
usuarios = Dict{String, Usuario}()

# Diccionario de tareas (cada tarea es una TUPLA: (nombre, prioridad))
tareas = Dict{String, Vector{Tuple{String, Int}}}()

# =========================
# ARRAY
# =========================
lista_tareas = ["Estudiar", "Ejercicio", "Leer", "Programar"]

# =========================
# SET
# =========================
tareas_completadas = Dict{String, Set{String}}()

# =========================
# AGREGAR DATOS
# =========================
usuarios["Ana"] = Usuario("Ana", 20)
usuarios["Luis"] = Usuario("Luis", 22)

tareas["Ana"] = [("Estudiar", 1), ("Leer", 3), ("Ejercicio", 2)]
tareas["Luis"] = [("Programar", 1), ("Leer", 2)]

tareas_completadas["Ana"] = Set{String}()
tareas_completadas["Luis"] = Set{String}()

# =========================
# TUPLA
# =========================
function info_usuario(nombre)
    u = usuarios[nombre]
    return (u.nombre, u.edad)
end

# =========================
# FUNCIÓN PRINCIPAL
# =========================
function siguiente_tarea(nombre)
    if !haskey(tareas, nombre) || isempty(tareas[nombre])
        println("No hay tareas")
        return
    end

    # Ordenar por prioridad (menor número = más importante)
    sort!(tareas[nombre], by = x -> x[2])

    # Tomar la primera tarea
    tarea = popfirst!(tareas[nombre])

    # Guardar como completada
    push!(tareas_completadas[nombre], tarea[1])

    return tarea
end

# =========================
# EJECUCIÓN
# =========================
println("Información del usuario:")
println(info_usuario("Ana"))

println("\nSiguiente tarea para Ana:")
println(siguiente_tarea("Ana"))

println("\nTareas completadas:")
println(tareas_completadas["Ana"])