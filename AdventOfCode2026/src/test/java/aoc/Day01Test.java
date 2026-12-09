package aoc;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Day01Test {

    @Test
    void countsLines() {
        assertEquals(3, Day01.part1("a\nbb\nccc"));
    }

    @Test
    void sumsLineLengths() {
        assertEquals(6, Day01.part2("a\nbb\nccc"));
    }
}
