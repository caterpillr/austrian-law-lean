# Review vor dem PR: Tiroler G-VBG 2012, Vorrückung, Zulagen, Anfall, Fahrtkosten (§§ 43 bis 68a)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Frischer Leser. Zuerst Gesetzestext (mit der Gesamtfassung vom 27. Dezember 2026), Fragen und Signaturen, eigene Antworten und Grenztage, dann Code; das frühere Review erst danach. Kein Build, keine Ausführung: Die Beispiele sind aus den Definitionen abgelesen.

Klassen: 1 = falsches rechtliches Ergebnis, 2 = Widerspruch zum Text in Sonderfällen oder stillschweigend angenommene Voraussetzung mit Ergebnisfolge, 3 = überzogen oder unvollständig, 4 = Unschärfe.

Pfade: `V` = AustrianLawLean/TirGVBG/Vorrueckung.lean, `Z` = …/Zulagen.lean, `A` = …/Anfall.lean, `FK` = …/Fahrtkosten.lean, `F` = AustrianLawLean/Fragen/TirGVBGBesoldung.lean.

Die Grenztage der §§ 43, 44 Abs 8, 48 Abs 7, 55a, 55b, 64, 64a und 52 Abs 5 decken sich mit den eigenen.

## Klasse 1

**K1-1. §§ 58, 68, 68a „zulässig“ für pädagogisches Personal und Assistenzkräfte.** `Z`: `zulage58Zulaessig`, `leitungsZulagenZulaessig`, `stellvertreterZulaessig`.
§ 106 Abs 3: „Pädagogischen Fachkräften gebührt die besondere Zulage zum Monatsentgelt (§ 47), die Zulage für wiederkehrende besondere Leistungen (§ 58), die Leiterzulage (§ 68) und die Funktionszulage (§ 68a) nicht.“ Gleich § 112 Abs 3 (Assistenzkräfte, über § 113 auch Schulassistenz) und § 114 Abs 2 (Freizeitpädagogen).
Fall: Kindergartenpädagogin, `leitungsZulagenZulaessig ⟨2026,9,1⟩ false 100 0 1000 = some true`; richtig ist nein. Nirgends im Kopf oder unter „Nicht modelliert“ genannt; das Prüfblatt sagt zu §§ 100 ff, sie änderten Ergebnisse nur über § 46 Abs 1. Vorschlag: Eingabe „Entlohnungsschema ki, Ak oder Fp“ (dann `some (betrag == 0)`).

**K1-2. `hoeherZulaessig` deckelt auch Gesundheitsberufe bei drei Stufen.** `V`.
§ 121 lit d: § 44a gilt im 8. Abschnitt nicht; dort gilt § 124 Abs 2: „in eine höhere Entlohnungsstufe als jene, in die er einzustufen wäre, eingestuft werden“, ohne Obergrenze von drei Stufen.
Fall: Pflegekraft nach § 115, `hoeherZulaessig 2 6 .ja .ja = .nein`. Vorschlag: Eingabe `abschnitt8`, dann `none` (auch Stichtag vor 2025: `none`).

## Klasse 2

**K2-1. Sonderzahlung beim Ausscheiden: § 38 sagt etwas anderes als § 51 Abs 2.** `A`: `sonderzahlungNachEndeBis`.
§ 38: „Bei Beendigung des Dienstverhältnisses ist die Sonderzahlung im Monat des Ausscheidens fällig.“ § 51 Abs 2: „binnen einem Monat nach der Beendigung“. Das Modul liest nur § 51. Ende 31. 1. 2027: Modell 1. 3., nach § 38 Jänner. Vorschlag: beide Stellen nennen, Ergebnis als offene Spanne oder Abschnitt `## Spannungen` (Wortlautfrage) mit Gegenlesart.

**K2-2. `gefahrenErschwernisMonat` gibt jedem außerhalb des 8. Abschnitts 6,5 v. H.** `Z`.
§ 46 Abs 4 nennt nur „Vertragsbediensteten im Sinn des Abs. 2“ (bzw. Abs 5). Die Funktion hat weder `einrichtung` noch `dienst` noch Stichtag: `gefahrenErschwernisMonat false 300000 = 19500` auch für eine Verwaltungskraft und auch vor dem 1. 7. 2026. Vorschlag: Signatur wie `pflegedienstzulage`, `Option`. (Das frühere K4-1 ist hier nicht erledigt.)

**K2-3. `frage_kinderzulage_verspaetet` sagt „Nein“, ohne die Ausnahme.** `F`.
§ 48 Abs 6: „wenn er aber nachweist, dass er von dieser Tatsache erst später Kenntnis erlangt hat, binnen einem Monat nach Kenntnis“. Wer die Geburt nachweislich erst spät erfährt und dann meldet, bekommt die Zulage ab dem Monat der Geburt. Auch „oder an diesem Tag, wenn an einem Monatsersten gemeldet“ fehlt. Vorschlag: „Nein, außer Sie weisen nach, erst später davon erfahren zu haben.“

## Klasse 3

**K3-1. Weitere Funktionen ohne die Grenze zum 8. Abschnitt.** `V`: `ergaenzungszulage`, `monateInGruppeA`, `inStufe3a` (§ 121 lit c, e; dort §§ 123, 128 bis 130). `A`: `nebengebuehrRuht` gilt nicht für die Überstundenzuschlagspauschale, § 135 Abs 5: ruht „vom Tag nach dem Ablauf dieses Monats“. `Z`: `aerzteRufbereitschaft`: Mit Zuschlagspauschale rechnen §§ 134, 136 vom Monatsentgelt „einschließlich der Überstundenzuschlagspauschale“; weder Parameter noch Doc-Kommentar sagen das. Vorschlag: Eingabe oder ausdrückliche Grenze im Doc-Kommentar.

**K3-2. „Zulässig“ bei nur notwendigen Bedingungen.** `Z`: `zulage58Zulaessig`, `leitungsZulagenZulaessig`, `stellvertreterZulaessig` prüfen nur die Höchstgrenze (nicht § 58 Abs 1, § 68 Abs 1, § 68a Abs 1). Vorschlag: `…WahrtHoechstgrenze`. Dazu: § 52 Abs 10 zählt die Nebengebühren der Spitalsärzte abschließend auf, § 58 fehlt dort; `zulage58Zulaessig` hat keine Eingabe dafür.

**K3-3. Schriftform der Meldung nach § 64 Abs 7.** `FK`: `zuschussAb`. „binnen einer Woche schriftlich zu melden“: weder Eingabe noch unter „Nicht modelliert“. Vorschlag: im Doc-Kommentar als Voraussetzung „`meldung` ist der Tag der schriftlichen Meldung“.

**K3-4. Medizinische Assistenzberufe.** `Z`: `pflegedienstzulage`. § 46 Abs 2 nennt das MABG, lit a bis c nennen für diese Berufe keinen Betrag; `Dienst` kennt sie nicht, mit `.anderer` kommt `some 0` (Nein aus Schweigen). Vorschlag: eigener Konstruktor mit `none`.

**K3-5. `frage_vordienstzeiten` ohne Meldefrist.** `F`. „Es zählen … viereinhalb Jahre“ gilt nur bei Mitteilung binnen drei Monaten und Nachweis binnen einem Jahr (§ 44 Abs 8). Ein Halbsatz genügt.

## Klasse 4

* **K4-1.** `frage_ticket_frist` (`F`): „Spätestens ab dem 1. April … jedenfalls“ ist nicht Teil des Satzes; `erstattungAbBeiVerspaetung ⟨2027,4,1⟩ = ⟨2027,4,1⟩` mitbeweisen.
* **K4-2.** Satzname `pflege_grenzen` gibt es auch in `TirGVBG/Karenz.lean`. Vorschlag: `pflegezulage_stufengrenzen`.
* **K4-3.** `frage_nachtdienst`: „eines festgelegten Monatsgehalts“ sagt Laien nichts; besser „eines Landes-Vertragsbediensteten im Schema Gesundheit, Klasse 12, Stufe 9“.
* **K4-4.** `genau_zwei_kilometer`, `ticket_schliesst_zuschuss_aus`, `haushalt_vor_alter`, `nie_beide_zulagen` entfalten nur die Definition, stehen aber als Befund bzw. in der Modultabelle ohne Hinweis (AGENTS 3.2).
* **K4-5.** Ohne Stichtagsgrenze, anders als die Nachbarn: `inStufe3a`, `kinderzulageAn`, `kinderzulageAb`, `zahltag` (§ 51 in der Fassung ab 1. 9. 2026), `zuschussAb`, `anspruchsStrecke`.
* **K4-6.** `stufeAm` gibt für Gruppe b ohne Reifeprüfung mit Vertrag aus der Zeit vor 2012 eine sichere Stufe, obwohl § 157 Abs 3 (Stufen 9a, 13a) nicht modelliert ist; die Grenze gehört in den Doc-Kommentar. § 5 (Übernahme: Behandlung, als ob schon Vertragsbediensteter) wird nicht genannt.
* **K4-7.** § 157 Abs 7 ist im Text unvollständig („durch Verordnung die Gewährung einer Zulage für den Zeitraum eines Kalenderjahres.“, das Verb fehlt): Kandidat für die Seite „Fehler“, ohne Wirkung auf das Paket.
* **K4-8.** Übersichtsseiten: `site/fristen.md` fehlt die Frist für Vordienstzeiten (drei Monate, Nachweis ein Jahr; §§ 44 Abs 8, 124 Abs 5) und das Ansuchen um das Jahresticket (§ 64a Abs 2); `site/meldepflichten.md` fehlen Kinderzulage (ein Monat, § 48 Abs 6) und Fahrtkostenzuschuss (eine Woche schriftlich, § 64 Abs 7). `betraege.md` und `altersgrenzen.md`: nichts Dringendes.

## Prüfblatt und Rechtsprechung

* Neu gelesen, als ohne Wirkung geführt: § 47 (Verordnungsermächtigung) und § 160 Abs 2: stimmt. § 1: als Voraussetzung vertretbar; Abs 2 lit a, g, h (Musikschullehrer, Auszubildende, Lehrlinge, Praktikanten, Ferialkräfte) nimmt aber Leute aus, die sich „bei einer Tiroler Gemeinde“ angesprochen fühlen.
* Die Zeile „100 ff“ ist falsch (K1-1); §§ 38, 123, 124, 134 bis 136 fehlen in der Tabelle. Die Zeile zu § 51 Abs 2 („ohne Verschiebung“) widerspricht dem Code, der verschiebt.
* Abfrage wiederholt: „G-VBG 2012 §64“, Justiz, Rechtssätze: 0 Treffer; zusätzlich „§52“: 0.

## Erledigung

Alle Funde gegen die Gesamtfassung nachgelesen; der 8. Abschnitt (§§ 115 bis 139) und die §§ 102 bis 114 wurden für die vier Module durchgesehen.

| Fund | Erledigung |
|---|---|
| K1-1 | Neue Eingabe `kinderUndSchule` (§§ 106 Abs 3, 112 Abs 3 auch über § 113, 114 Abs 2) in den drei Höchstgrenzen; dann wahrt nur 0 die Grenze. |
| K1-2 | `hoeherZulaessig` hat Stichtag und `abschnitt8`; dort und vor 2025 `none`. |
| K2-1 | `sonderzahlungNachEndeBis` gibt die offene Spanne zwischen § 38 und § 51 Abs 2; Wortlautfrage im Modulkopf. |
| K2-2 | `gefahrenErschwernisMonat` prüft Stichtag, 8. Abschnitt, Einrichtung und Dienst. |
| K2-3 | Frage nennt die Ausnahme der späteren Kenntnis und den Monatsersten; Satz beweist beide Fälle. |
| K3-1 | `abschnitt8` in `ergaenzungszulage`, `monateInGruppeA`, `inStufe3a`; §§ 134 bis 136 in Doc-Kommentaren und unter „Nicht modelliert“. |
| K3-2 | Umbenannt in `…WahrtHoechstgrenze`; Eingabe für Spitalsärzte (§ 52 Abs 10) bei § 58. |
| K3-3 | Doc-Kommentar: `meldung` ist die schriftliche Meldung. |
| K3-4 | Konstruktor `medizinischerAssistenzberuf` mit `none`. |
| K3-5 | Frage nennt die Fristen von drei Monaten und einem Jahr. |
| K4-1 | `erstattungAbBeiVerspaetung` mitbewiesen. |
| K4-2 | Umbenannt in `pflegezulage_stufengrenzen`. |
| K4-3 | Bezugsgehalt benannt. |
| K4-4 | Sätze als unmittelbar aus der Definition folgend gekennzeichnet; Modultabelle nennt andere Schlüsselsätze. |
| K4-5 | Stichtagsgrenzen in `inStufe3a`, `kinderzulageAb`, `zahltag`, `zuschussAb`. `kinderzulageAn` hat kein Datum des Ereignisses (Doc-Kommentar), `anspruchsStrecke` ist eine reine Streckenregel ohne Ergebnis über den Anspruch in Geld. |
| K4-6 | Doc-Kommentar von `stufeAm` nennt § 157 Abs 3 und § 5. |
| K4-7 | Im Kopf unter „Nicht modelliert“ vermerkt. |
| K4-8 | Vordienstzeiten und Jahresticket auf der Fristenseite, Kinderzulage und Fahrtkostenzuschuss auf der Meldepflichtenseite. |
