# Review: Entscheidungsbäume Sozialversicherung (Branch `baum-sv`, Commit 3572c3253)

Unabhängiges Lesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 5 · K2: 9 · K3: 4 · K4: 5**

## K1: falsches Rechtsergebnis

1. **Geringfügig Beschäftigte bekommen „Krankengeld ab dem 4. Tag“.** `site/dot/sv-krankengeld-anspruch.dot` (Kästen `vers`, `aus`), `ASVG/DiagrammKrankengeld.lean`. Wer geringfügig arbeitet, antwortet „Job läuft: ja“ und findet sich in den Ausschlussbeispielen nicht. Norm: § 5 Abs 1 Z 2 und § 7 Z 3 lit a ASVG: „in der Unfallversicherung … die im § 5 Abs. 1 Z. 2 von der Vollversicherung ausgenommenen Beschäftigten“. Ohne Selbstversicherung gibt es keine Krankenversicherung. Vorschlag: eigene Weiche „nur geringfügig, ohne Selbstversicherung → kein Krankengeld“.
2. **Versehrtenrente: Studierende und Lehrlinge mit Unfall im Job werden an die 50 % verwiesen.** `site/dot/sv-unfall-rente.dot` (`streng`), `DiagrammArbeitsunfall.lean:193`, Seite „Bei Schülerinnen, Schülern, Studierenden … um mindestens die Hälfte“. § 203 Abs 2: „Wegen Arbeitsunfällen der nach § 8 Abs. 1 Z 3 lit. h, i und l in der Unfallversicherung Teilversicherten“. Die Schwelle hängt an der Versicherung, aus der der Unfall stammt, nicht an der Person. Ein Werkstudent mit 30 % liest „Keine Rente“. Ein Lehrling in der Berufsschule hält sich für einen Schüler. Vorschlag: „Ist der Unfall beim Besuch der Schule, Universität oder des Kindergartens passiert (nicht bei einem Job oder in der Lehre)?“ Seite ebenso.
3. **Berufsschutz verlangt „90 Monate in diesem Beruf“.** `site/dot/sv-invalid-schutz.dot` (`monate`). § 255 Abs 2 Satz 2: „in zumindest 90 Pflichtversicherungsmonaten eine Erwerbstätigkeit nach Abs. 1 oder als Angestellte/r ausgeübt“. Alle erlernten, angelernten und Angestellten-Monate zählen. Folge: fälschlich „Kein Schutz“. Vorschlag: „90 Monate in erlernten oder angelernten Berufen oder als Angestellte/r“, auch für „halb so viele, mindestens 12“.
4. **Angestellte ohne erlernten Beruf landen bei „Kein Schutz“.** Gleiches Bild (`beruf` → nein). § 273 Abs 1: Berufsunfähigkeit misst sich an „ähnlicher Ausbildung“, wenn 90 Monate „als Angestellte/r oder nach § 255 Abs. 1“ vorliegen. Ein erlernter Beruf ist nicht nötig. Bild 1 und die Seite sagen nur „ähnliche Regeln“. Vorschlag: erste Frage „Angestellte/r mit 90 Monaten?“ → Berufsschutz.
5. **Krankengeld nach ausgeschöpfter Dauer fehlt, die Überschrift führt in die Irre.** `site/dot/sv-krankengeld-dauer.dot` („Gleiche Krankheit innerhalb von 13 Wochen nach dem Ende zählt zusammen“), Seite „Kommt dieselbe Krankheit innerhalb von 13 Wochen wieder, zählen die Zeiten zusammen“. Das ist § 139 Abs 3 und gilt nur beim Wegfall „vor Ablauf der Höchstdauer“. Ist die Höchstdauer abgelaufen, entsteht nach § 139 Abs 4 ein neuer Anspruch „erst wieder“ nach mindestens 13 Wochen anspruchsbegründender Versicherung (sonst 52 Wochen). Bloßes Abwarten genügt nicht. Vorschlag: beide Regeln getrennt nennen.

## K2: unehrlicher Typ, Umkehrschluss, Lücke

1. `sv-tod-antrag.dot` (`zwei` → `ab-tod`): „Die Rente läuft dann ab dem Tag nach dem Tod“ auch dann, wenn nur eine Unfallmeldung in den zwei Jahren liegt. § 86 Abs 4 Satz 2: Dann gilt das Einlangen der Meldung „als Tag der Einleitung des Verfahrens“, und nach Satz 1 fällt die Leistung mit diesem Tag an. Bei später Meldung geht die Zeit davor verloren. Das bestehende `Verwirkung88.unfallAnfall` gibt in diesem Zweig `entstanden` zurück; es ist mitzuprüfen (nicht Teil dieses Pakets, Lesart am Text, keine Judikatur gesucht).
2. `sv-anmeldung-tun.dot`: „Beiträge verjähren meist nach 3 Jahren, bei falschen Angaben nach 5“. § 68 Abs 1 Satz 2: Wurden die Angaben nicht fristgerecht gemacht, beginnt die Frist „erst mit dem Tage der Meldung“. Satz 3 nennt auch „keine“ Angaben. Der Kasten „gar nicht angemeldet“ und die Seite sagen nichts dazu, dass verjährte Zeiten für die Pension fehlen können (§ 225 Abs 1 Z 1). Vorschlag: im Kasten `gar` zur Eile raten und die Regel mit Satz 2 nennen.
3. `sv-anmeldung-art.dot`: „freier Dienstvertrag“ führt ohne Bedingung zu „Voll versichert“. § 4 Abs 4 verlangt Arbeit für einen Dienstgeber im Geschäftsbetrieb (oder die öffentliche Hand), Entgelt, im Wesentlichen persönliche Leistung und keine wesentlichen eigenen Betriebsmittel, und nennt Ausnahmen (GSVG-Versicherte). Ein freier Dienstvertrag mit einem Privathaushalt ist nicht erfasst.
4. `sv-krankengeld-anspruch.dot` (`lohn`): „Wie viel Lohn zahlt der Arbeitgeber jetzt weiter?“ § 143 Abs 1 Z 3 stellt auf den „Anspruch auf Weiterleistung“ ab. Zahlt der Arbeitgeber rechtswidrig nicht, ruht das Krankengeld nach dem Wortlaut trotzdem. Vorschlag: „Auf wie viel Lohn haben Sie Anspruch?“
5. Gleiches Bild, `job-weg`: „Nach Job-Ende gibt es Krankengeld nur in kurzen Fristen (meist: krank in den ersten drei Wochen danach)“. Wer beim Job-Ende schon krank war, bekommt weiter (§ 122 Abs 1 Schlussteil Satz 3: „auch über das Ende der Versicherung hinaus weiterzugewähren“).
6. `sv-unfall-rente.dot` (`keine-rente`): Die Gesamtrente fehlt. § 210 Abs 1: Mehrere Versicherungsfälle mit zusammen mindestens 20 % (in den Sonderfällen 50 %) ergeben eine Rente, auch wenn der einzelne Unfall darunter bleibt.
7. `sv-unfall-art.dot` (`dienst`): „Während der Arbeitszeit und …“ ist enger als § 175 Abs 1 („örtlichen, zeitlichen und ursächlichen Zusammenhang“). Bei Nein folgt „Meist kein Arbeitsunfall“. Die Ausnahmenliste nennt weder den Weg zur Toilette oder Kantine (Abs 2 Z 7; steht nur im anderen Ast) noch berufliche Kurse (§ 176 Abs 1 Z 5).
8. `sv-witwen-ehe.dot` (`dauer`): „Pension auf Dauer“ ohne Hinweis auf die Wartezeit (§ 236 Abs 1 Z 1, Versicherungsfall des Todes). Sie steht nur unter „Nicht im Baum“. Das gilt auch für `g-pension` („möglich“ ist dort schwächer). Vorschlag: im Kasten „wenn die Versicherungsmonate reichen“.
9. `sv-invalid-schutz.dot` (`monate`): Die Verlängerung des 15-Jahre-Rahmens fehlt (§ 255 Abs 2 Satz 4: Kindererziehung und andere Zeiten nach § 8 Abs 1 Z 2 lit a, d, e, g, Rehabilitationsgeld). Wer in Karenz war, antwortet fälschlich Nein.

## K3: fehlende Prüfung

1. `kg_meldung_wie_modell` prüft zwei Modellwerte und getrennt ein Blatt; es verbindet Kasten und Modell nicht. Die Seite zählt die Meldung zu „verglichen“.
2. Kein Satz vergleicht `vers`/`aus`/`kg-aus` mit `KrankengeldLuecken138.anspruchAusVersicherungen`, und keiner die Frage nach den Schülern mit § 203 Abs 2. Daher blieben K1-1 und K1-2 unentdeckt.
3. Die `*_proben`/`*_kanten` halten nur Beschriftung und Pfeile fest; laut Bericht wurde die Mutation danach nicht wiederholt.
4. `site/fristen.md` fehlt die Zwei-Jahres-Regel der Unfallversicherung (§ 86 Abs 4). Der Bericht nennt das als offen; PAKET.md verlangt die Zeile im selben Paket.

## K4: Text

1. `sv-invalid-schutz.dot` (`k-haerte`): „kann Invalidität bejaht werden“; § 255 Abs 3a: „gilt sie auch dann als invalid“.
2. `sv-witwen-ehe.dot` (`ausn`): „frühere Ehe miteinander“ ohne die Bedingung des § 258 Abs 3 Z 3 (Anspruch bei Fortdauer der früheren Ehe nicht ausgeschlossen).
3. `sv-unfall-art.dot` (`telort`): Die Alternative in § 175 Abs 1a Z 1 Schlussteil (Entfernung wie der übliche Arbeitsweg) fehlt neben „in der Nähe“.
4. `sv-anmeldung-art.dot` (`teil`): Hausbesorger sind nie geringfügig (§ 5 Abs 3 Z 2); fehlt.
5. `sv-unfall-art.dot` (`freizeit`): Feuerwehr und Rettung als Freiwillige (§ 176 Abs 1 Z 7) und Kurse (Z 5) wären für Laien die wichtigsten Beispiele.

## Wortvergleich (Stelle gegen Kasten)

| Norm | Kästen | Ergebnis |
| --- | --- | --- |
| § 175 Abs 1, 1a, 2 | unfall-art, -unterwegs | Weg, Arzt, Pause, Kinderweg stimmen; K2-7, K4-3 |
| § 203, § 210 | unfall-rente | Zahlen und Drei-Monats-Frist stimmen; K1-2, K2-6 |
| § 363 Abs 1 | unfall-rente | stimmt |
| § 138, § 139, § 143 | krankengeld | vierter Tag, 26/52/78, Meldewoche, Hälfte stimmen; K1-1, K1-5, K2-4, K2-5 |
| §§ 215 bis 219 | tod-wer, -familie | 20/40, 20/30, Eltern, Deckel 20 % stimmen |
| § 86 Abs 4 | tod-antrag | K2-1 |
| §§ 5, 10, 60, 68 | anmeldung | 551,10, Beginn, Abzug stimmen; K2-2, K2-3, K4-4 |
| §§ 236, 254, 255, 255b, 273 | invalid | Wartezeit, dauerhaft/vorübergehend, Härtefall-Zahlen, 60/120 Monate stimmen; K1-3, K1-4, K2-9 |
| § 258 Abs 2 bis 4 | witwen | 35 J., 3/5/10 J., 2 J., 65/60, 30 Monate, Geschiedene stimmen; K2-8, K4-2 |
| § 67 Abs 2 ASGG | alle | 4 Wochen (Kranken-, Unfallversicherung), 3 Monate (Pension) stimmen |

Werkzeuge: `vorpruefung.py` 3 Hinweise in fremden Modulen; `zitate.py --offline`, `kernlogik.py`, `stellen.py` (0 Fehler) ohne Befund zum Paket.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate, keine SVG-Ansicht, keine Judikatursuche. § 189/191 (Behandlung), § 141 (Höhe), § 19a, § 252 Abs 1 nur über Modell oder gar nicht. Ob die Klagefrist beim Rehabilitationsgeld drei Monate beträgt, ist nicht belegt geprüft. `stellen.py --streng`, `hinweise.py` und `doppelte-saetze` nicht gesondert ausgewertet.
