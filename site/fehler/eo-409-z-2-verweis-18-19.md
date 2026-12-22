---
titel: EO § 409 Z 2 verweist auf das „nach §§ 18 und 19 bezeichnete Bezirksgericht“, die §§ 18 und 19 bezeichnen seit 2021 kein Gericht mehr
bestimmung: § 409 Z 2 Exekutionsordnung (EO), Zuständigkeit für die Vollstreckbarerklärung ausländischer Exekutionstitel, mit §§ 4 bis 5c, 18 und 19 EO
art: Verweis ins Leere (Ziel nach einer Neuregelung nicht nachgezogen)
issue: keines
modul: AustrianLawLean/EO/Vollstreckbarerklaerungsverfahren409.lean
kurz: Außerhalb Wiens soll neben dem Gericht am Wohnsitz oder Sitz auch das „nach §§ 18 und 19 bezeichnete Bezirksgericht“ zuständig sein. Seit 1. 7. 2021 regelt § 18 das Ruhen und Fortsetzen des Verfahrens und § 19 das Exekutionspaket; welches Gericht zuständig ist, steht in den §§ 4 bis 5c.
---

## Wortlaut vorher und nachher

Heute (`NOR40187891`, Fassung vom 22. 12. 2026, seit 2. Jänner 2017 unverändert):

> § 409 EO: „Für die Vollstreckbarerklärung ist zuständig:“ Z 1 „das Bezirksgericht, bei dem der Verpflichtete seinen Wohnsitz oder Sitz hat, oder“ Z 2 „das nach §§ 18 und 19 bezeichnete Bezirksgericht, in Wien das nach dem Bezirksgerichts-Organisationsgesetz für Wien in Exekutionssachen zuständige Gericht.“

Die §§ 18 und 19 heute:

> § 18 Abs 1 (`NOR40233532`): „Wird die Exekution zur Hereinbringung einer Geldforderung bewilligt, ohne dass Vermögensobjekte angeführt werden, so ist die Exekution so lange von Amts wegen fortzusetzen, bis die Forderung hereingebracht ist oder das Exekutionsverfahren eingestellt wird.“

> § 19 Abs 1 Satz 1 (`NOR40233533`): „Die Exekution zur Hereinbringung einer Geldforderung wird auf die Vermögensobjekte und mit den Exekutionsmitteln geführt, die auf Antrag des betreibenden Gläubigers vom Gericht bewilligt wurden.“

Die §§ 18 und 19 bis 30. Juni 2021:

> § 18 (alt, `NOR40163850`): „Sofern im gegenwärtigen Gesetze nichts anderes angeordnet wird, ist als Executionsgericht einzuschreiten berufen:“ Z 1 bis 4 nannten dann je nach Vermögen das Bezirksgericht, etwa Z 3 bei Forderungen das Gericht, „bei welchem der Verpflichtete seinen allgemeinen Gerichtsstand in Streitsachen hat“.

> § 19 Satz 1 (alt, `NOR12020941`): „Wenn die Execution auf ein unbewegliches, in einer Landtafel, in einem Berg- oder Eisenbahnbuche eingetragenes Gut oder auf bücherlich eingetragene Rechte an einem solchen Gute geführt wird, so ist das Bezirksgericht Executionsgericht, bei welchem sich die Landtafel, das Berg- oder das Eisenbahnbuch befindet, worin das Gut eingetragen ist.“

## Fassungsgeschichte

* **Bis 1. Jänner 2017** stand die Regel wortgleich in § 82 (`NOR40009499`). Die EO-Novelle 2016 (BGBl. I Nr. 100/2016, Z 21) änderte nur die Nummer: „Die §§ 79 bis 84 erhalten die Bezeichnungen §§ 406 bis 411.“ Der Verweis stimmte damals.
* **Seit 1. Juli 2021** gelten die §§ 17 bis 22 in neuer Fassung (Gesamtreform des Exekutionsrechts, BGBl. I Nr. 86/2021, Z 27 des Artikels zur EO): „Die §§ 17 bis 21 samt Überschriften werden durch folgende §§ 17 bis 22 samt Überschriften ersetzt“. Dabei wurde § 18 zu ‚Ruhen und Fortsetzung des Exekutionsverfahrens‘ und § 19 zu ‚Exekutionspaket‘. Die örtliche Zuständigkeit regelt dieselbe Novelle neu in den §§ 4 bis 5c.
* **Ursprung des Fehlers:** am Bundesgesetzblatt belegt. BGBl. I Nr. 86/2021 enthält keine Anordnung zu § 409. Der neue § 437 aus derselben Novelle verweist für die Zuständigkeit bereits auf die „§§ 4 ff“.

Geprüft am 22. 12. 2026 an der authentischen Fassung im RIS: [BGBl. I Nr. 100/2016](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2016_I_100/BGBLA_2016_I_100.pdfsig), [BGBl. I Nr. 86/2021](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2021_I_86/BGBLA_2021_I_86.pdfsig). Der Fehler liegt also nicht im RIS, sondern im Gesetz.

## Was ungereimt ist

§ 409 Z 2 setzt voraus, dass die §§ 18 und 19 ein Bezirksgericht bezeichnen. Das tun sie seit 1. Juli 2021 nicht mehr. Mutmaßlich gemeint ist das Gericht, das heute nach den §§ 4 ff für die Exekution zuständig ist; das ist ein Schluss aus der Geschichte der Bestimmung, der Text sagt es nicht.

**Wen es betrifft:** Hat der Verpflichtete seinen Wohnsitz oder Sitz in Österreich, hilft Z 1. Für einen Verpflichteten ohne Wohnsitz und Sitz im Inland, der hier Vermögen hat, nennt § 409 nach dem Wortlaut außerhalb Wiens kein Gericht. Für Wien nennt Z 2 das Gericht selbst.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: Das RIS liefert zur Norm „EO § 409“ bei Justiz keine Treffer, weder bei den Rechtssätzen noch bei den Entscheidungstexten (22. 12. 2026). Die acht Rechtssätze zum alten § 82 stammen aus der Zeit, als der Verweis noch stimmte.

## Was das Modell tut

`EO.Vollstreckbarerklaerungsverfahren409` rechnet beide Lesarten (`Lesart409`): nach dem heutigen Text bezeichnet Z 2 außerhalb Wiens kein Gericht, als Verweis auf die Zuständigkeit zur Exekution das Gericht nach § 4 oder § 5b. Wo sie auseinandergehen, ist das Ergebnis offen (`zustaendigBeide409`). Dass nach dem Wortlaut eine Lücke bleibt, zeigt `zustaendig409_verweis_leer`. Das Modell ändert den Gesetzestext nicht.
