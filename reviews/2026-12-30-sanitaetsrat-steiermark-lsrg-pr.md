# Review: Steiermärkisches Landessanitätsratsgesetz §§ 3, 5, 6, 7

Keine Rechtsauskunft. Geprüft gegen LST40023381 bis LST40023390 und die Geschäftsordnung (20000060); kein RIS-Abruf, kein Build.

## Klasse 2 (Prosa)

1. **`site/beitraege/befunde/StmkLSRG.md`:** „ein Umlaufbeschluss braucht alle elf Stimmen“ liest sich als Einstimmigkeit. § 7 Abs 5
   verlangt nur, dass alle ihre Stimme **abgegeben** haben; `umlaufBeschlossen true 11 6 false = some true`. Die Überschrift „fallen die
   Schwellen zusammen“ (`halb_gleich_mehr_als_halb`) kommt im Text darunter nicht vor. Vorschlag: „… braucht die Stimmabgabe aller elf
   Mitglieder“ und die Schwelle sechs nennen (oder Überschrift ändern).

## Klasse 3

2. **`umlaufBeschlossen` / Annahme „Unmögliche Eingaben … ergeben `none`“:** `dafuer > abgegeben` wird nicht geprüft:
   `umlaufBeschlossen true 10 11 true = some false`. Ebenso `beschlossen true 0 0 true = some true` (Vorsitz stimmt dafür, keine Stimme dafür).
3. **`beschlossen` bei Stellvertretung:** Die Annahmen sagen, die Gleichstandsregel für die Stellvertretung werde nicht gerechnet. Die
   Funktion antwortet dennoch immer (`vorsitzDafuer = false` → `some false`); Schweigen wird so zu „nein“.
4. **Befund „Geheime Abstimmung“ / Geschäftsordnung:** Ein zweiter Widerspruch fehlt: GO § 5 Abs 3 verlangt für die Einberufung
   **drei** Mitglieder (außerordentliche Sitzung), § 6 Abs 2 des Gesetzes **zwei**. Die Annahme zitiert daraus nur „binnen
   angemessener Frist“, ohne das zu sagen.
5. **Frage `frage_stmk_weiterausueben`:** „ein Mitglied“ gilt nur für bestellte Mitglieder (nicht für die Leitung nach § 2 Abs 1 Z 1);
   30. statt 31. 12. ist eine Zählweise (Lesart), was die Antwort nicht sagt, obwohl der Kopf der Fragen das verspricht.
6. **`## Rechtsprechung`:** „keine Entscheidung legt §§ 3, 5, 6 oder 7 … aus“ steht neben „nicht gelesen sind die übrigen Treffer“.
   Vorschlag: „unter den gelesenen Entscheidungen legt keine …“.

## Geprüft ohne Fund

Schwellen 6 von 11 (§ 5, § 7 Abs 1), Gleichstand 4:4 samt Enthaltung, Umlauf 10 von 11, „mindestens drei“, Einberufung (§ 6 Abs 2, 3),
30./31. 12. 2026 und Klemme 28. 2. 2027, Geltungsbeginn, Gesetzeszitate wörtlich, „mindestens vier“ in GO § 7 Abs 3.
Von den „no effect“-Zeilen des Prüfblatts nachgelesen: §§ 4 Abs 1 und 9 (§ 9 Satz 2 ist eine Frist für 2019, im Kopf als nicht modelliert genannt).

## Erledigung

- 1: Befund neu gefasst
- 2: `umlaufBeschlossen` weist mehr Ja-Stimmen als abgegebene ab; `beschlossen true 0 0 true` bleibt, weil die Beschlussfähigkeit dort Eingabe ist
- 3: `beschlossenUnterStellvertretung` gibt beim Gleichstand `none`
- 4: zweiter Widerspruch zur Geschäftsordnung genannt
- 5, 6: Frage und Rechtsprechungsabschnitt präzisiert
