---
titel: GenG § 24 Abs 3 verweist seit 2018 auf die falschen Sätze des Abs 1
bestimmung: § 24 Abs 3 Genossenschaftsgesetz (GenG)
art: Verweis nach Einschub nicht angepasst
issue: keines
modul: AustrianLawLean/GenG/Aufsichtsrat.lean
kurz: Für den freiwilligen Aufsichtsrat gelten „Abs. 1 dritter und vierter Satz“. Seit 2018 steht davor ein neuer Satz über die Quote. Der Verweis erfasst seither die Quote statt der Abberufung.
---

## Wortlaut

§ 24 Abs 3 GenG (`NOR40194119`): „In anderen Fällen als in dem im Abs. 1 erster Satz genannten Fall kann die Bestellung eines Aufsichtsrats im Genossenschaftsvertrag festgesetzt werden. Für diesen Aufsichtsrat gilt Abs. 1 dritter und vierter Satz entsprechend.“

Die Sätze des § 24 Abs 1:

| Inhalt | bis 31. Dezember 2017 (`NOR40098048`) | seit 1. Jänner 2018 (`NOR40194119`) |
|---|---|---|
| Quote („§ 86 Abs. 7 bis 9 AktG ist sinngemäß anzuwenden.“) | fehlt | Satz 3 |
| Wer gewählt werden kann | Satz 3 | Satz 4 |
| Jederzeitiger Widerruf | Satz 4 | Satz 5 |

## Was ungereimt ist

BGBl. I Nr. 104/2017 fügte die Quote als dritten Satz ein und ließ den Verweis in Abs 3 stehen. Wörtlich gelesen gilt für den freiwilligen Aufsichtsrat jetzt die Quote, der Widerruf durch die Generalversammlung aber nicht mehr.
Die Quote kann dort nie greifen: Sie setzt mehr als 1 000 Arbeitnehmer voraus, und ab 40 ist der Aufsichtsrat schon Pflicht.

## Folge

Bei einem freiwilligen Aufsichtsrat ist nicht mehr klar geregelt, ob die Generalversammlung ein Mitglied jederzeit abberufen kann. Der OGH hat den Verweis im Jahr 2005 wörtlich gelesen (6 Ob 3/05t), aber zu einer anderen Frage. Rechtsprechung zum verschobenen Verweis: nicht gefunden (RIS, OGH, Rechtssätze zu § 24 GenG, 25. Dezember 2026). Die Materialien zu BGBl. I Nr. 104/2017 sind nicht geprüft.

## Was das Modell tut

`GenG.Aufsichtsrat.jederzeitAbberufbar` antwortet für den freiwilligen Aufsichtsrat ab 2018 mit `offen`.
