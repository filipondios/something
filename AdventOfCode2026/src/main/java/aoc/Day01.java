package aoc;

/**
 * Ejemplo de solución. Crea uno por día: {@code DayNN} con {@code part1}/{@code part2}.
 */
public final class Day01 {

    private Day01() {
    }

    /** Sustituye por la lógica real del problema. */
    public static long part1(String input) {
        return input.lines().count();
    }

    public static long part2(String input) {
        return input.lines().mapToLong(String::length).sum();
    }
}
