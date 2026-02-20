Feature: Szám kerekítése
    Mint felhasználó
    Szeretnék kerekíteni egy számot egy adott tizedesjegyre
    Hogy pontosabb számításokat végezhessek

Scenario Outline: Szám kerekítése felfelé
    Given a szám értéke "<number>"
    And a tizedesjegyek száma "<decimals>"
    When kerekítem a számot
    Then az eredmény "<answer>" kell legyen


Examples:
    | number            | answer | decimals |
    | 3.7               |  4     |    0     |
    | 3.2               |  3     |    0     |
    | 3.45              |  3.5   |    1     |
    | 3.456             |  3.46  |    2     |
    | 3.5               |  4     |    0     |
    | -3.7              |  -4    |    0     |
    | -3.2              |  -3    |    0     |