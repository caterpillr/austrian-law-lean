# Review baum-h, Teil 2: Kinderbetreuungsgeld und Unterhaltsvorschuss

Stand des geprüften Zweigs: `b15e15395` gegen `origin/main`. Geprüft am 30. Dezember 2026. Geprüft sind die 14 Bilder (`site/dot/kbg-*.dot`, `uvg-*.dot`), die beiden Seiten, die Fristenbeiträge KBGG und UVG, die neuen Definitionen in `KBGG/Kinderbetreuungsgeld.lean` und die tragenden Stellen der Modelle. Lean wurde nicht ausgeführt.

K1 = falsche Aussage oder falscher Schluss. K2 = zu weit, ungedeckt oder irreführend. K3 = klein.

**Zahl der Funde: 4 K1, 8 K2, 11 K3.**

## K1

### K1-1. `kbg-konto`, Kasten `d-kteil`: die vorbehaltenen Tage sind nicht immer 91

- **Dort steht:** „jedem 91 Tage vorbehalten, zusammen 456 bis 1063 Tage.“
- **Es gilt:** § 3 Abs 2 Satz 2 KBGG (NOR40269655): „Jedem Elternteil ist hierbei eine Anspruchsdauer von 91 Tagen unübertragbar vorbehalten.“ Das gilt für die Variante 365/456. Für längere Dauern sagt § 5 Abs 2 (NOR40182277): „§ 3 Abs. 2 erster und zweiter Satz ist dabei sinngemäß und verhältnismäßig anzuwenden.“ Bei 851 Tagen sind es 212 Tage (1063 − 851). Das eigene Modell rechnet so (`kontoMaxMitPartner d = d + 91 * d / 365`).
- **Schaden:** Wer bei 851 Tagen plant, dass der andere Elternteil nur 91 Tage nimmt, glaubt, selbst bis zu 972 Tage beziehen zu können. Tatsächlich sind es höchstens 851. Die restlichen 121 Tage verfallen, bei 17,64 Euro am Tag sind das rund 2 100 Euro.
- **Vorschlag:** „jedem rund ein Fünftel vorbehalten (91 Tage bei 365, 212 Tage bei 851). Allein höchstens 365 bis 851 Tage.“

### K1-2. `kbg-art`, Kästen `g8a`, `g8b`, `g18`: Überschreiten der Zuverdienstgrenze schließt nicht aus

- **Dort steht:** `g8a` „Beim Bezug höchstens 8 600 € Einkünfte im Jahr und kein Geld vom AMS?“ Bei „nein“ kommt man nur noch zum Konto oder zu `w-hoch`.
- **Es gilt:** § 8a Abs 1 KBGG (NOR40111561): „Übersteigt der Gesamtbetrag der maßgeblichen Einkünfte gemäß § 8 den Grenzbetrag nach § 2 Abs. 1 Z 3 bzw. § 24 Abs. 1 Z 3, so verringert sich das für das betreffende Kalenderjahr gebührende Kinderbetreuungsgeld um den übersteigenden Betrag.“ Nur das Geld vom AMS schließt beim einkommensabhängigen Geld ganz aus (§ 24 Abs 1 Z 3 zweiter Halbsatz).
- **Schaden:** Eine Mutter mit 9 000 Euro maßgeblichen Einkünften und hohem Gehalt davor wird auf das Konto geschickt. Einkommensabhängig bekäme sie den Tagsatz (bis 80,12 Euro) und nur 400 Euro weniger. Bei 60 Euro am Tag sind das rund 21 500 statt 15 016 Euro. Die Wahl bindet beide Eltern, ändern lässt sie sich nur 14 Tage lang.
- **Modell:** `pruefung` liefert bei Überschreiten `einkommenZuHoch`, und `kbg_art_wie_modell` vergleicht damit. Die Einschleifung steht nur getrennt in `MassgeblicheEinkuenfte`.
- **Vorschlag:** AMS-Geld und Grenze trennen. Bei „über der Grenze“: „Kein Ausschluss: Gekürzt wird um den Betrag über der Grenze. Vor der Wahl rechnen.“ Dasselbe in `w-hoch`.

### K1-3. `uvg-grund`, Kasten `haft`: nicht nur Strafhaft

- **Dort steht:** „Sitzt der Elternteil, der zahlen soll, über 1 Monat hier in Strafhaft und zahlt nicht?“
- **Es gilt:** § 4 Z 3 UVG (NOR40108912): „dem Unterhaltsschuldner auf Grund einer Anordnung in einem strafgerichtlichen Verfahren länger als einen Monat im Inland die Freiheit entzogen wird und er deshalb seine Unterhaltspflicht nicht erfüllen kann“. Untersuchungshaft und strafrechtliche Unterbringung fallen darunter.
- **Schaden:** Bei Untersuchungshaft antwortet man „nein“. Ohne Titel führt der Baum dann zu `g-ohne` („Zuerst Unterhalt festsetzen lassen“), mit Titel zur Exekution. Vorschuss gibt es erst ab dem Monat des Antrags (§ 8). Jeder verlorene Monat bleibt verloren.
- **Vorschlag:** „Ist der Elternteil wegen eines Strafverfahrens länger als 1 Monat hier eingesperrt (auch U-Haft) und zahlt deshalb nicht?“

### K1-4. `uvg-grund`, Kasten `fest`: „obwohl er zahlen könnte“ führt bei unbekanntem Aufenthalt in eine Sackgasse

- **Dort steht:** „Unterhalt wegen des Elternteils nicht festsetzbar, obwohl er zahlen könnte?“ Bei „nein“: „Zuerst Unterhalt festsetzen lassen. Dann der Vorschuss.“
- **Es gilt:** § 4 Z 2 UVG (NOR40108912): „… nicht gelingt, außer dieser ist nach seinen Kräften offenbar zu einer Unterhaltsleistung beziehungsweise einer höheren Unterhaltsleistung nicht imstande“. Der Vater muss also nicht nachweislich zahlen können. OGH 10 Ob 47/26y vom 30. 6. 2026 (Volltext, Rz 27): „Der Umstand, dass Aufenthalt und Lebensverhältnisse des Unterhaltsschuldners derzeit unbekannt sind, hindert eine Bevorschussung (in voller Richtsatzhöhe des § 6 Abs 2 UVG; RS0125664) nicht“. RS0076273: „Ein Beweisdefizit oder Zweifel über die Leistungsfähigkeit machen die Unfähigkeit nicht offenbar“.
- **Schaden:** Das ist der typische Fall des § 4 Z 2: Der Vater ist verschwunden, niemand weiß, ob er zahlen könnte. Wer deshalb „nein“ sagt, soll zuerst etwas tun, das nicht geht.
- **Vorschlag:** „Lässt sich der Unterhalt wegen des Elternteils nicht festsetzen (z. B. Aufenthalt unbekannt), und ist nicht offensichtlich, dass er nichts zahlen kann?“ Das Modell beschreibt das Feld schon richtig („der nicht offenbar unfähig ist“), nur der Kasten nicht.
- **Hinweis:** RS0076267 verlangt, dass der Schuldner „dem Grunde nach“ leistungsfähig ist. Der Vorschlag widerspricht dem nicht.

## K2

### K2-1. `kbg-anspruch`, Kästen `bescheid` und `a-bescheid`

Jeder Bescheid führt zu „Die Frist läuft“, auch ein alter. Wer vor Monaten eine Ablehnung bekommen hat und jetzt (neues Kind, neue Umstände) den Anspruch prüfen will, kommt nicht über die erste Frage. Vorschlag: Frage „Bescheid in den letzten vier Wochen zugestellt?“.

### K2-2. `uvg-anspruch`, Kästen `beschl` und `u-beschl`

Wie K2-1: Auch ein Bewilligungsbeschluss von vor Jahren führt zu „Frist läuft: Rekurs binnen 14 Tagen“. Gerade diese Familien brauchen die Weitergewährung binnen drei Monaten (§ 18 Abs 1 Z 1), und Bild 1 führt nicht dorthin. Vorschlag: „Beschluss in den letzten 14 Tagen zugestellt?“ und in `u-beschl` oder daneben: „Vorschuss läuft aus: Bild 6.“

### K2-3. `kbg-wahl`, Kasten `w-offen`

Hier landet, wer den Antrag schon gestellt hat und nicht weiß, ob 14 Tage vorbei sind. Der Kasten sagt „Rechtzeitig (182 Tage) beantragen“. Das passt nicht, der Antrag ist ja gestellt. Es fehlt der einzige dringende Schritt (§ 26a Satz 3, NOR40182294: Bekanntgabe „binnen 14 Kalendertagen ab der erstmaligen Antragstellung“). Vorschlag: „Wollen Sie wechseln, melden Sie das heute schriftlich der Kasse. Dann erst das Datum prüfen.“

### K2-4. `kbg-art`: „Einkünfte“ sind nicht das, was man verdient

Nur `g18` sagt, dass die Kasse Gehalt hochrechnet. `g8a` und `g8b` sagen nichts. Nach § 8 Abs 1 Z 1 wird Gehalt um 30 % erhöht und auf ein Jahr umgerechnet. Wer 7 500 Euro im Bezug verdient, hält sich für unter der Grenze, gerechnet werden aber rund 9 750 Euro. Folge: Kürzung und Rückforderung. Vorschlag: in allen drei Kästen „Gehalt mal 1,3, auf ein Jahr gerechnet“.

### K2-5. `kbg-art`, Kasten `w-beide`, und die Seite: das einkommensabhängige Geld senkt den eigenen Unterhalt

§ 24e Satz 3 KBGG (NOR40254088): „Abweichend von § 42 gilt das Kinderbetreuungsgeld nach diesem Abschnitt als Einkommen des beziehenden Elternteiles und mindert dessen Unterhaltsansprüche.“ Das Konto tut das nicht (§ 42). Wer getrennt ist und selbst Unterhalt bekommt, muss das vor der bindenden Wahl wissen. Vorschlag: ein Satz im Kasten oder unter „Was Sie wissen sollten“.

### K2-6. `kbg-konto`, Kasten `d-kallein`: Verlängerung für Alleinstehende ohne die Bedingungen

Dort steht „Bis 91 Tage länger … oder als alleinstehend ohne Unterhalt.“ § 5c Abs 2 (NOR40182280) verlangt zusätzlich einen Antrag auf Unterhaltsfestsetzung und ein Einkommen von höchstens 1 400 Euro im Monat (in den 121 Tagen davor und während der Verlängerung; 300 Euro mehr ab der dritten unterhaltenen Person). Vorschlag: „alleinstehend, Unterhalt beantragt, aber noch nicht gezahlt, höchstens 1 400 € Einkommen“.

### K2-7. `uvg-dauer`, Kasten `lauf`

„Gibt es schon einen Vorschuss?“ Wessen Vorschuss letzten Monat ausgelaufen ist, sagt „nein“. Er bekommt `d-neu` („Ab dem Monat des Antrags“) und erfährt nichts von den drei Monaten (§ 18 Abs 1 Z 1, NOR40108921). Vorschlag: „Gibt oder gab es schon einen Vorschuss?“

### K2-8. UVG-Beträge 2027 sind schon kundgemacht

Die Kästen nennen nur 2026, die Seite sagt „Ab 2027 sind sie neu.“ BGBl. II Nr. 386/2026 (23. 12. 2026) ändert in § 293 Abs 1 lit c sublit bb ASVG „statt 855,16 € mit 883,38 €“. Nach § 6 Abs 1 und 2 UVG (aufgerundet) sind das 2027: höchstens 883,38 Euro, feste Beträge 310, 442 und 575 Euro. Das gilt ab übermorgen. Schaden: Wer im Jänner nach `h-titel` „höchstens 855,16 €“ beantragt, bekommt nur die beantragte Höhe (§ 5 Abs 1) und verliert bis zu 28,22 Euro im Monat. Vorschlag: in `h-titel`, `h-fest`, `h-offen` beide Jahre nennen; Seite und `UVG/Hoehe.lean` nachziehen.

## K3

1. `kbg-beihilfe`, `h-konto` und `h-partner`: § 8a Abs 2 Satz 1 kürzt die Beihilfe nur, wenn die Grenzen um höchstens 15 % überschritten sind. „Keine Beihilfe“ bei 9 000 Euro kann deshalb abschrecken; `h-konto` erwähnt die Kürzung nur für „nachher“. Ob beim Antrag mit erwarteten 9 000 Euro ein Anspruch besteht, habe ich nicht an Rechtsprechung geprüft. Vorschlag: „Bis 15 % darüber: trotzdem beantragen, gekürzt.“
2. `kbg-bescheid`, `b-klage`: „Postweg zählt nicht“ kann man als „per Post geht nicht“ lesen. Gemeint ist § 67 Abs 2 Satz 2 ASGG: „Die Tage des Postenlaufs werden in die Frist nicht eingerechnet.“ Vorschlag: „Aufgabe bei der Post am letzten Tag genügt.“
3. `kbg-bescheid`, `b-ohne`: Für den Fall, dass die Kasse gar nicht entscheidet, fehlt die Säumnisklage (§ 67 Abs 1 Z 2 ASGG, in der Krankenversicherung nach drei Monaten; § 27 Abs 4 KBGG).
4. `kbg-wahl`, `w-fest`: „hilft vielleicht ein neuer Antrag“ ist durch RS0128677 gedeckt. Es fehlt, dass der alte zurückgezogen und gleichzeitig der neue eingebracht werden muss.
5. `kbg-anspruch`, `haus`: „für mindestens 91 Tage?“ Eltern eines Neugeborenen sagen „nein“. Vorschlag: „seit oder voraussichtlich mindestens 91 Tage“.
6. `kbg-wohnen`, `auf`: Auch das Kind muss rechtmäßig hier sein (§ 2 Abs 1 Z 5, NOR40280960).
7. `kbg-art`, `erw`: Geringfügige Arbeit zählt nicht (§ 24 Abs 2: kranken- und pensionsversicherungspflichtig). „versichert gearbeitet“ sagt das nicht. In mehreren KBG-Bildern (`fam`, `haus`, `erw`, `g8a`, `g18`) fehlt „weiß nicht“, und die Seite sagt nicht, was dann zu tun ist.
8. Seite KBG: Der Familienzeitbonus fehlt ganz. Er verfällt, wenn er nicht binnen 121 Tagen ab der Geburt beantragt wird (§ 3 Abs 3 Satz 2 FamZeitbG). Ein Satz unter „Was Sie wissen sollten“ genügt.
9. Fristenbeitrag KBGG: Es fehlen die 14 Tage für die Änderung der Art (§ 26a) und die 91 Tage für die Änderung der Dauer (§ 5a Abs 2).
10. `uvg-dauer`, `d-verl`, und `uvg-titel`, `g-exek`: `d-verl` nennt die Bedingungen nicht (§ 18 Abs 1 Z 2 und Abs 2). `g-exek` nennt nur die Exekution im Inland; lebt der Schuldner im Ausland, verlangt § 3 Z 2 den Vollstreckungsantrag für das Ausland.
11. Seite UVG, „Ab 18“, und Bild 3: Der Vorschuss läuft bis zum Ende des Monats des 18. Geburtstags (§ 20 Abs 2). Bei Haft kann in den ersten sechs Monaten zwischen Titelvorschuss und festem Betrag gewählt werden (RS0076036, nur Rechtssatz); `haft` führt nur zum festen Betrag.

## Antworten auf die Fragen und Zweifel

**Kinderbetreuungsgeld**

- „Bescheid: ja“: siehe K2-1.
- 91 Tage und „Meldung bis 14 Tage zu spät schadet nicht“: richtig (§ 2 Abs 6). Vertriebene: richtig (§ 2 Abs 1 Z 5 lit d).
- 182 Tage Erwerbstätigkeit, 14 Tage Pause, Mutterschutz und Karenz bis 2 Jahre: richtig (§ 24 Abs 1 Z 2, Abs 2).
- 8 600 und 18 000 Euro, 41,14 und 80,12 Euro: richtig für 2026 und 2027; die Anpassung ist für 2026 bis 2028 ausgesetzt (§ 51 Abs 1). Die Grenzen selbst werden nicht angepasst. „80 Prozent“ bezieht sich auf das Wochengeld, das sagt der Kasten nicht. Sonderleistung und Umstiegsverbot: richtig (§ 24d Abs 1, § 24e Satz 2).
- Zwei Wechsel, Blöcke von 61 Tagen, 61 Tage Vorbehalt einkommensabhängig, 91 Tage Härtefall beim Konto, 31 Tage gemeinsam: richtig. Vorbehalt beim Konto: K1-1.
- Partnerschaftsbonus 40:60, je 124 Tage, Antrag binnen 124 Tagen ab dem letzten Tag der höchstmöglichen Dauer, „Erst alles beziehen“: richtig (§ 5b, NOR40255886).
- „binnen 14 Tagen“: Kalendertage ab dem Antrag, nicht ab der Mitteilung (§ 26a; RS0131102, nur Rechtssatz). Der neue Antrag vor einem Bescheid stützt sich auf RS0128677 (nur Rechtssatz).
- Vier Wochen Klagefrist, Postlauf, 33 Euro während der Klage: richtig (§ 67 Abs 2 ASGG; § 24d Abs 2).
- Familienzeitbonus als Hinweis: ja, K3 Nr. 8. Eltern-Kind-Pass (1 300 Euro, Nachbringen bis zum 18. Lebensmonat, ohne eigenes Verschulden keine Kürzung): richtig (§ 3 Abs 4, § 7 Abs 2 und 3).

**Unterhaltsvorschuss**

- 855,16, 300, 428, 556 Euro: richtig für 2026. 2027: K2-8.
- Strafhaft: K1-3. Vaterschaft (§ 4 Z 4): richtig. „Titel über 3 Jahre alt“ (§ 4 Z 2, ab Erlassung): richtig.
- Exekution: Der Antrag genügt, er muss nicht erfolglos gewesen sein; er muss auch die begehrten Monate erfassen (RS0135229, nur Rechtssatz). Ob unregelmäßiges oder spätes Zahlen „nicht zur Gänze“ ist, habe ich nicht geprüft.
- Subsidiär Schutzberechtigte sind gleichgestellt (RS0126325, nur Rechtssatz).
- EU-Bürger: „Offen, Antrag stellen“ ist vertretbar. Der Unterhaltsvorschuss fällt nicht unter die VO 883/2004 (RS0128665, nur Rechtssatz). Eine Entscheidung, die für EU-Kinder mit Wohnsitz hier unter Art 18 AEUV ausdrücklich ja sagt, habe ich nicht gefunden.
- Ab 18: richtig, mit Monatsende (K3 Nr. 11). „5 weitere Jahre“ und drei Monate: richtig.
- Rekurs 14 Tage: in Ordnung; das Problem ist der Weg dorthin (K2-2).

## Geprüft und richtig

- Die neuen Definitionen `dauerAenderungRechtzeitig`, `bonusAntragsfristTage`, `bonusAntragRechtzeitig`, `sonderleistungZusteht`, `sonderleistungWaehrendKlageCent` passen zum Wortlaut (§ 5a Abs 2, § 5b Satz 5, § 24d Abs 1 und 2). Bei `dauerAenderungRechtzeitig` ist die Zählung als Lesart benannt.
- Fristenbeiträge: 182 Tage, 124 Tage und drei Monate Weitergewährung stimmen.
- Seite KBG zu § 5a (Zustimmung, 61 Tage), Mehrlingen, Wochengeld und Meldepflicht.
- Seite UVG zu Antrag, Vertretung (§ 9 Abs 2), Exekution und Rekurs.
- „Was bewiesen ist“: Beide Seiten sagen richtig, dass die Kastentexte nicht bewiesen sind. Zu KBG: Die Sätze prüfen den Vorbehalt von 91 Tagen nicht (deshalb blieb K1-1 unbemerkt), `kbg_art_wie_modell` vergleicht mit dem Modell, das K1-2 teilt, und `kbg_wahl_wie_modell` vergleicht das Modell nur an einem festen Beispiel.
- 10 Ob 47/10z trägt die Aussage zum Exekutionsantrag (die betreffenden Stellen gelesen).

## Ungeprüft

- Kein Lean-Lauf, kein Gate, kein Bau. PNG-Bilder nicht angesehen, nur die DOT-Dateien.
- `stand/*.json` und `verify/beitraege` nicht nachgerechnet.
- EU-Koordinierungsrecht beim Kinderbetreuungsgeld, Vertriebene beim Unterhaltsvorschuss.
- § 46 AußStrG nicht neu gelesen.
- Rechtssätze ohne Volltext: RS0125664 und RS0076273 nur als Rechtssatz (RS0125664 auch in 10 Ob 47/26y zitiert), RS0076267, RS0076036, RS0126325, RS0128665, RS0128677, RS0131102, RS0135229. Von 10 Ob 47/26y habe ich die Teile zum Sachverhalt und zu § 4 Z 2 gelesen.
