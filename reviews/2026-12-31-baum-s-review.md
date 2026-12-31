# Review Thema S (Eigentümerbeschluss, Meldepflicht) und Fristen je Land

Unabhängige Zweitlesung. Inoffiziell, keine Rechtsauskunft. **K1: 5, K2: 4, K3: 5, K4: 13.**

## K1: falsches Rechtsergebnis

**K1-1 Abgenommener Anschlag: „Die Frist läuft noch nicht“.** `WEG/DiagrammBeschluss.lean:86` fragt „Hängt das Ergebnis schon als Anschlag im Haus?“. Wer den Aushang gesehen hat, der inzwischen weg ist, antwortet Nein und liest, die Frist laufe nicht. § 24 Abs 6: „innerhalb eines Monats ab Anschlag“; das Abnehmen ändert den Beginn nicht. Vorschlag: „Hängt oder hing das Ergebnis schon im Haus (auch in einem anderen Stiegenhaus)?“, bei unklar weiter wie bisher.

**K1-2 § 29 Abs 4 fehlt.** `:116`, `:151` (Blatt kein29). Gefragt wird „Belastet Sie die Änderung stark …“, sonst „Die Aufhebung braucht starke Belastung oder fehlende Rücklage“. § 29 Abs 4: „Würde die Veränderung nur zu einer Beeinträchtigung des Antragstellers führen, die finanziell ausgeglichen werden kann, so hat das Gericht auszusprechen, dass die Veränderung nur gegen Entrichtung einer … Entschädigung vorgenommen werden darf.“ Wer mäßig, aber ausgleichbar beeinträchtigt ist, wird weggeschickt und versäumt die drei oder sechs Monate. Vorschlag: nach „Belastet Sie die Änderung?“ (ohne „stark“) fragen oder im Kasten die Entschädigung samt Antragsfrist nennen.

**K1-3 Rücklage: Merkmal fehlt.** `:116`. § 29 Abs 2 Z 2: Kosten „unter Berücksichtigung auch der in absehbarer Zeit anfallenden Erhaltungsarbeiten“. Wer nur die Änderung mit der Rücklage vergleicht, antwortet falsch Nein. Vorschlag: „… auch mit den bald nötigen Reparaturen“.

**K1-4 Wohnungseigentumsbewerber.** `:79`, `:136`. „Anfechten können nur Wohnungseigentümer.“ § 37 Abs 5 Satz 1 und 3: Nach Anmerkung der Zusage gelten die §§ 16 bis 34 auch für die Verwaltung; ein Bewerber mit bekanntem künftigem Anteil hat „die Rechte eines Miteigentümers“, sofern ein anderer Bewerber schon Miteigentum erworben hat. Falsche Verneinung im Neubau. Vorschlag: Frage „… Wohnungseigentümer (oder Bewerber mit angemerkter Zusage)?“ oder Satz im Kasten.

**K1-5 „Zu spät“ auch ohne Anschein eines Beschlusses.** `:147`. Pfad: Minderheit ja → „vielleicht kein Beschluss“ → Bild 3 → Monat vorbei → nicht eingebracht → „Dafür ist es zu spät“. RS0118450: Ohne Anschein (Minderheit unter Ausschluss der Mehrheit) „ist unheilbare Nichtigkeit anzunehmen“. Der Kasten und die Seite nennen diesen Rest nicht. Vorschlag: „Ausnahme: Hat nur eine Minderheit ohne die anderen entschieden, kann der Beschluss nichtig sein. Lassen Sie das prüfen.“

## K2: unehrlich, Umkehrschluss, Widerspruch

**K2-1 „deutlich stärker“.** `MeldeG/DiagrammMeldepflicht.lean:189`. § 1 Abs 7 verlangt das „überwiegende Naheverhältnis“, nicht ein deutlich stärkeres. Wer knapp überwiegend gebunden ist, landet bei „Offen, bei Gleichstand …“. Vorschlag: „Zu welcher Unterkunft ist Ihre Bindung stärker?“, Antwort „gleich oder unsicher“.

**K2-2 „Was bewiesen ist“ (WEG-Seite):** „Keine Antwort ‚unklar‘ führt zu ‚zu spät‘.“ Falsch: Fehler „weiß nicht“, Monat ja, eingebracht nein führt zu „zu spät“. `unklar_nie_zu_spaet` verlangt nur `m = offen ∨ e = offen`. Vorschlag: „Ist unklar, ob der Monat vorbei ist oder der Antrag ankam, sagt Bild 3 nicht ‚zu spät‘.“

**K2-3 „dringende Arbeiten“** (WEG-Seite, „Ohne Frist zum Beschluss“). § 30 Abs 1 Z 1 spricht von „Arbeiten im Sinne des § 28 Abs. 1 Z 1“ (Erhaltung), nicht nur dringenden. Erfundene Einschränkung. Vorschlag: „Erhaltungsarbeiten“.

**K2-4 Steiermark, Unwirksamkeit (unsicher).** Fristenzeile: „nach zwei weiteren Jahren ohne Antrag oder Erklärung wird der Kauf unwirksam“. § 29 Abs 2 StGVG: „… binnen zweier Jahre nach Ablauf der einmonatigen Frist nach **§ 31 Abs. 2**“; das ist die Frist nach einem Bescheid über ein schon verbüchertes Geschäft, nicht die Frist des § 7 Abs 1. Möglicherweise Redaktionsversehen; die Zeile sollte das nicht als sicher sagen. Vorschlag: „sofort nachholen, sonst kann der Kauf unwirksam werden“.

## K3: fehlende Prüfung oder Angabe

1. Kasten gastlang (`DiagrammMeldepflicht.lean:216`): Gästeverzeichnis ohne Frist. § 5 Abs 1: „unverzüglich, jedenfalls aber innerhalb von 24 Stunden“. Ergänzen.
2. WEG-Seite/Bild 3: Nennt der Verwalter ein falsches Anschlagsdatum, zählt trotzdem der wirkliche Anschlag (OGH 5 Ob 183/24h, RS0135296). Die Seite verweist nur auf das mitgeteilte Datum. Ein Satz dazu.
3. Fristenzeilen Burgenland, Kärnten, Salzburg (Wildschaden): „außer Sie waren unverschuldet verhindert“. Gesetz: „durch ein unvorhergesehenes oder unabwendbares Ereignis ohne … Verschulden“. Die Kurzform ist milder. Ergänzen.
4. Kästen anm, abm, pflicht: kein Hinweis auf Fristende am Wochenende oder Feiertag (site/fristen.md: „nicht sicher, früher handeln“); nur Kasten umm hat ihn. Ergänzen.
5. Kasten spaet und WEG-Seite, „gegen einen Mehrheitseigentümer“ (unsicher): Nach RS0121904 ist ein als Beschluss bekanntgemachter Willensakt des Mehrheitseigentümers zunächst nach Beschlussrecht zu bekämpfen. Als Ausweg nach Fristablauf mit Vorbehalt nennen.

## K4: Text

1. Modul `WEG/Minderheit` nennt RS0109262 „nur auf der Seite zum Entscheidungsbaum“; dort steht er nicht.
2. WEG-Seite, § 16 Abs 5: „binnen zwei Monaten“ ab **Zugang der Verständigung** (mit Belehrung); wesentliche dauernde Beeinträchtigung bleibt abwehrbar.
3. Kasten entoffen: „ist strittig“ ist nirgends belegt. „ist offen“.
4. Fristenzeile Salzburg: 50 000 Euro nur bei Vorsatz, fahrlässig bis 10 000 (§ 63 Abs 2).
5. WEG-Seite „Nur gemeinsam“: sicher formuliert; das Modul führt die Frage als nicht entschieden.
6. Meldeseite „Schutzadresse“: nur Betreuungseinrichtung mit Kooperationsvereinbarung und deren Bestätigung (§ 2 Abs 4).
7. Kasten grp: zu viele Merkmale; teilen in „Spital oder Heim (unter 18)?“ und „Heer, Polizei, Justizwache, Katastrophenhilfe im Gemeinschaftsquartier?“. Ebenso mittel (Kriterien in den Seitentext).
8. Bild 7: „gesetzliche Vertretung“ klingt nach der „gesetzlichen Erwachsenenvertretung“; dazu „auch Vorsorgevollmacht, gewählte und gerichtliche Erwachsenenvertretung“.
9. Kasten kein (Bild 2 WEG): „Nach dem Anschlag: Bild 3“; bei Änderungen am Haus auch Bild 4.
10. „Was bewiesen ist“ (Meldeseite): zum Hauptwohnsitz nur fünf Beispiele, kein allgemeiner Satz.
11. Kästen frei3, frei2: „Bleiben Sie länger, anmelden“ ohne Frist; ab wann gezählt wird, sagt das Gesetz für die nachträgliche Verlängerung nicht.
12. Kasten umzug: „spätestens drei Tage nach dem Auszug“ passt nur zur Abmeldung; die Ummeldung erfolgt „gleichzeitig“ (§ 3 Abs 3).
13. Kasten spaet: § 30 Abs 2 „binnen drei Monaten“ **ab Erkennbarkeit**, bei unverhältnismäßigem Nachteil.

## Pflichttabelle (verneinende, entwarnende, erlaubende Blätter)

| Blatt | Merkmale am Normtext | Ergebnis |
|---|---|---|
| mieter | Wohnungseigentümer; § 37 Abs 5 fehlt | K1-4 |
| nichtAngeschlagen | Anschlag; „hing“ fehlt | K1-1 |
| weiter3, weiterAnschlag, sonderregel | §§ 17, 32 (Quoren stimmen; vorläufige Benützungsregelung mit zwei Dritteln nicht genannt) | ok |
| nichtig | RS0118450/451 am Dokument geprüft | ok |
| andereWege, laeuft, eingangOffen | § 24 Abs 6, § 52 Abs 2 Z 6, Einlangen (5 Ob 183/24h) | ok |
| spaet24 | Nichtigkeit fehlt | K1-5 |
| ordentlich | § 29 Abs 1, unklar führt nicht hierher | ok |
| kein29 | Abs 2 Z 1, Z 2, Abs 4 | K1-2, K1-3 |
| jaStimme | „jeder der Überstimmten“; Nichtstimmende zum Antrag | ok |
| antrag29, -Sechs, -Unklar | 3/6 Monate ab Anschlag | ok |
| frei3 | § 2 Abs 2 Z 1, § 1 Abs 4 | ok, K4-11 |
| freiAmt | § 2 Abs 2 Z 2 bis 4; Z 3 nur Wohnung | ok |
| freiGruppe | Abs 3 Z 2 bis 4, „anderswo gemeldet“ vorher gefragt; „vorübergehend“ aus VwGH 2002/05/0929 | ok |
| frei2 | Wohnung, anderswo gemeldet, höchstens zwei Monate, unentgeltlich; unklar nie frei | ok |
| weiterer | § 1 Abs 7 Absicht; unklar führt zu offen | ok |
| unterkunftgeber, obsorge, vertreter, werOffen | § 7 Abs 1 bis 3 | ok |

## Wortvergleich neue Funktionen

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `fristMonateP24` | § 24 Abs 6 | stimmt |
| `befristetAnfechtbar` | RS0118450, RS0118451 | stimmt (Baum wertet sie nicht aus) |
| `antragsberechtigtP29` | § 29 Abs 1 | stimmt, Nichtstimmende offen |
| `meldender` | § 7 Abs 1 bis 3 | stimmt |
| `dauer`, `beginn` Grundkauf | 8 Länder | Zahlen und Einheiten stimmen |
| `dauer`, `beginn` Wildschaden | 7 Länder | stimmen; Kärnten ab Kennenmüssen |

## Fristen je Land

Alle 15 Zeilen an den Landesgesetzen gelesen, Fassungen 31. 12. 2026 und 2027 gleich. Dauer, Beginn, Empfänger und Strafhöchstbetrag stimmen (Einschränkungen: K2-4, K3-3, K4-4). Wien ohne Grundkauffrist und Tirol/Wien ohne Tagesfrist beim Wildschaden: bestätigt. Vorarlberg nennt keine Folge: bestätigt. Übereinstimmung mit `wildschaden-diagramm.md`: ja. Entfernte Zeile und die Sätze `wirkt_grundverkehr`, `frei_passt_grundverkehr`: Aussagen im neuen Modul erhalten, Kärnten- und OÖ-Hinweis im Beitrag erhalten. Freie Endtage beim Grundkauf offen: richtig. `stand/`: nichts verloren (vier Minuszeilen sind Kommaänderungen).

## Jahreswechsel

MeldeG §§ 2, 7, 22 und WEG §§ 24, 29, 52: zum 2. 1. 2027 dieselben Dokumente.

## Nicht geprüft

Werkzeuge ohne Lean, Lean-Bau, Mutation, gebaute Seiten und Bilder als Grafik (Vorgabe: nicht wiederholen); NAG; § 19a nur gelesen, nicht vertieft; RS0109645, RS0122307, RS0121904 nur im Rechtssatz, nicht in den Entscheidungen; später als Jänner 2027 kundgemachte Novellen; die elf Länderseiten einzeln.
