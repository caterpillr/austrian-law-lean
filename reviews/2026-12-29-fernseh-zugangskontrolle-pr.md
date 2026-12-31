# Unabhängige Prüfung: Fernseh-Exklusivrechtegesetz und Zugangskontrollgesetz (29. 12. 2026)

Inoffiziell, keine Rechtsauskunft.

Geprüft: `FernsehExklG/Exklusivrechte.lean`, `ZugKG/Zugangskontrolle.lean`, `Fragen/MedienZugang.lean` gegen den
gespeicherten RIS-Text (Gesamtfassungen vom 29. 12. 2026), dazu das Prüfblatt der Arbeitsunterlagen. Kein RIS-Abruf.
Klassen nach dem Prüf-Skill: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch zum Text, 3 überzogene
Behauptung, 4 kleinere Unschärfe.

## 1. Ergebnis

Keine Funde der Klasse 1: 70 vH, 24 Stunden, 90 Sekunden, 36 000 bis 58 000 Euro, 24 Monate, 360 Tagessätze und
15 000 Euro stimmen samt Richtung. Ein schwerer Fund der Klasse 2 (Z1, § 10 Abs 2 ZuKG) sollte vor dem Push behoben werden.

## 2. Klasse 2

**Z1. `strafbar`, `Tat.beteiligung`, `Tat.privat` (§ 10 Abs 2 ZuKG): Vorsatz auch für Herstellen und Einführen verlangt.**
Der Text lautet: „wer gewerbsmäßig (§ 70 StGB) Umgehungsvorrichtungen herstellt, einführt oder mit dem Vorsatz erwirbt oder
innehat, dass …“. Der besondere Vorsatz gehört nur zu „erwirbt oder innehat“. Das Modell verlangt `vorsatzWeitergabe` für
alle vier Handlungen. Gegenbeispiel (mit `decide` nachgeprüft): gewerbsmäßige Einfuhr, `umgehung := .ja`,
`gewerblich := .ja`, `vorsatzWeitergabe := .nein`, `verlangt := .ja`, `ausnahme := .nein` ergibt `.nein`; nach dem Text ist
die Tat strafbar. Derselbe Fehler steckt in `.privat` mit `ausschliesslichPrivat = false`; dort kommt hinzu, dass „sich
sonst verschafft“ (Abs 3) in Abs 2 nicht vorkommt. Betroffen sind auch der Befund „Strafbar ist er nur bei
Gewerbsmäßigkeit und dem Vorsatz der Weitergabe“ und der Docstring von `Tat`. Vorschlag: Handlung nach Abs 2 trennen
(herstellen/einführen ohne, erwerben/innehaben mit Vorsatz). `beteiligung` ist zudem der falsche Name, Abs 2 regelt
unmittelbare Täterschaft.

**F1. `frage_fernseh_reichweite_65_von_100` (§ 3 Abs 5 FERG): sicheres „Nein“.**
Auf „Reicht das?“ antwortet die Frage mit „Nein“. Nach Abs 5 „gilt“ die Verpflichtung „auch als erfüllt“, wenn der Sender
es nachweislich und zumutbar versucht hat. Der Nachsatz „ist hier nicht geprüft“ hebt das „Nein“ nicht auf. Außerdem gilt
§ 3 für nicht verlängerte Altrechte nicht (§ 1 Abs 2). Vorschlag: „Das ist offen“, oder die Frage auf die 70-vH-Schwelle
selbst stellen. Die Befund-Zeile für die Webseite („69 von 100 … reicht für § 3 Abs 1 nicht“) braucht denselben Vorbehalt.

**F2. `geldstrafeImRahmen` (§ 8 Abs 1 FERG): allgemeines Verwaltungsstrafrecht fehlt.**
`false` für 30 000 Euro liest sich als „unzulässig“. § 20 VStG (außerordentliche Milderung) und § 45 Abs 1 VStG
(Absehen, Ermahnung) können unter den Rahmen führen (Gesetzestext hier nicht nachgelesen). Weder diese noch die
Verjährung (§ 31 VStG, auch für § 13 ZuKG) stehen unter „Nicht modelliert“. Vorschlag: beide Köpfe ergänzen.

## 3. Klasse 3

**Z2. `privat_ausschliesslich_nein`, Befund „Der private Erwerb ist nicht strafbar“ (§ 10 Abs 3 ZuKG).** Abs 3 sagt nur
„nicht als Beteiligter (§ 12 StGB) zu bestrafen“. Für die unmittelbare Tat folgt das Ergebnis erst daraus, dass Abs 2
Gewerbsmäßigkeit verlangt; der Satz gibt aber auch mit `gewerblich := .ja` `.nein`. Das Beispiel dazu setzt zugleich
`ausschliesslichPrivat := true` und `vorsatzWeitergabe := .ja`, eine widersprüchliche Eingabe, die nicht abgefangen wird.

**Z3. `frage_zugang_privater_erwerb_nein`.** „Macht sie sich strafbar? Nein.“ gilt nur für das Zugangskontrollgesetz; andere
Strafbestimmungen sind nicht geprüft. Die Frage sollte das sagen. Die Eingabe (`gewerblich := .ja`,
`vorsatzWeitergabe := .ja`) passt nicht zur Privatperson der Geschichte.

**F3. `erheblicheBedeutung` (§ 4 Abs 1 FERG).** „mindestens zwei“ ist nur eine notwendige Bedingung („nur solche
Ereignisse“). Satz 1 verlangt zusätzlich erhebliche gesellschaftliche Bedeutung, und nach § 2 gilt als solches Ereignis
„nur jenes“, das in der Verordnung genannt ist. `.ja` unter diesem Namen sagt zu viel. Vorschlag: Name wie
`aufnahmeVoraussetzungErfuellt`.

**F4. `zeitversetztZulaessig` (§ 3 Abs 1 Satz 2, § 4 Abs 2 FERG).** `true` heißt nur „noch zeitversetzt im Sinn des Gesetzes“,
nicht „zulässig“. Der Kopf sagt das, der Name nicht.

**Z4. `verboten_egal_wo_niedergelassen` (§ 4 Abs 3 ZuKG).** Bewiesen ist „nicht im Inland ergibt `none`“. Name und Befund
behaupten etwas über die Niederlassung. Ein passender Name wäre `verboten_ausland_nicht_erfasst`.

## 4. Klasse 4

1. `frage_kurzbericht_90_sekunden`: Die Antwort beginnt nicht mit Ja, Nein oder Das ist offen („Die Obergrenze …“); gefragt
   ist „zulässig?“, der Satz beweist nur die Obergrenze. Beginn mit „Das ist offen“.
2. `frage_bereitstellung_sieben_tage`: Antwort beginnt mit „Bis zu sieben Tage“; „Der achte Tag ist offen, ob er ganz
   mitzählt“ ist unverständlich. `frage_zugang_verkauf_ohne_verlangen_offen`: beginnt mit „Offen“ statt „Das ist offen“.
3. `Sachverhalt.gewerblich` meint „gewerbsmäßig (§ 70 StGB)“, `Handlung.gewerblich` „gewerbliche Zwecke“ (§ 4). Gleicher Name,
   verschiedene Schwellen; umbenennen (`gewerbsmaessig`).
4. ZuKG-Kopf: `ausnahmeAbhaengigkeit` gibt es nicht (Feld heißt `ausnahme`). Der Satz „§ 11 … und § 12: Verfahrensrecht,
   ausgenommen die Verweise auf die StPO“ ist unverständlich; § 11 Abs 1 und 2 regeln die Einziehung selbst.
5. ZuKG-Kopf „Geltungsbeginn“: Die frühere Fassung des § 13 wird als nicht abgerufen bezeichnet. Sie liegt im
   Zwischenspeicher (`NOR40009641`); Abs 1 bis 5 Satz 1 lauten gleich, neu ist der Satz über die KommAustria. `none` vor dem
   1. 4. 2001 ist vorsichtig, der Grund sollte aber stimmen.
6. FERG-Kopf „Geltungsbeginn“: „`reichweiteAusreichend` … ist für frühere Ereignisse `offen`“ trifft nur
   `reichweiteAusreichendAm` (und ist dort `none`). Die frühere Fassung von § 3 (`NOR40150419`) liegt ebenfalls vor.
7. FERG-Kopf: Die Ereignisliste sei „eine Eingabe des Aufrufers“; keine Funktion hat eine solche Eingabe.
8. `kurzberichtObergrenze` liest den Wert in `vereinbart` nicht; `Option Nat` täuscht eine Prüfung der vereinbarten Dauer vor.
9. `bereitstellungFrist`: Läuft die Frist nach Kalendertagen ab dem Ende einer Sendung über Mitternacht (Beginn 23:50),
   endet sie erst nach 192 Stunden und 10 Minuten; Stunde 193 ergibt schon `.nein`. „unverändert“ und „auf Abruf“ sind keine
   Eingaben, `.ja` betrifft nur die Frist.
10. FERG „Stellen ohne Rechenregel“: § 4 Abs 3 enthält Fristen (acht Wochen, drei Monate) und gehört unter „Nicht modelliert“.
11. Die frühere Prüfdatei `reviews/2026-12-29-fernseh-zugangskontrolle.md` meldet unter „Erledigung“ Z9, Z10, F7 (§ 4 Abs 3),
    F8 und Q1 als erledigt; nach den Punkten oben trifft das nicht oder nur teilweise zu.

## 5. Prüfblatt und Beschreibung des Beitrags (Arbeitsunterlagen)

Unzutreffende Aussagen, vor einer Weitergabe zu berichtigen:

* „ohne Wirkung“ für FERG § 1 Abs 1: Er begrenzt das Gesetz auf Veranstalter unter österreichischer Rechtshoheit.
* „ohne Wirkung (Verfahren)“ für FERG § 4 Abs 2 und 3: Abs 2 bestimmt, ob zeitversetzt oder in Teilen gesendet werden darf,
  und damit, ob § 3 Abs 1 erfüllt ist.
* „ohne Wirkung auf die Rechnung“ für FERG § 8 Abs 2 bis 5: Für die Rechnung richtig, aber Abs 4 hat eine eigene Rechtsfolge
  (Verfahren zum Entzug oder zur Untersagung); als „nicht modelliert“ führen.
* „keine Frist in diesen Gesetzen“: FERG § 4 Abs 3 und § 5 Abs 5 und ZuKG § 12 Abs 2 (14 Tage) enthalten Fristen.
* VStG §§ 22 und 31 seien „im Kopf als offen genannt“: Keiner der Modulköpfe nennt sie.
* Beschreibung: „Alle Funktionen geben ihr Ergebnis als `Wertung` … oder als `Option` zurück“: `zeitversetztZulaessig`,
  `paragraph3Anwendbar` und `geldstrafeImRahmen` geben `Bool`. Die Zitate gelten dort als geprüft, Prüfblatt und Abgleich
  sagen „noch nicht geprüft“; den Stand vereinheitlichen.

## 6. Geprüft ohne Fund

Schwellen an beiden Rändern; § 1 Abs 2 (`paragraph3Anwendbar`); Stichtag 1. 1. 2024; Aufzählungen und Schlussteile von § 4
Abs 1 und 2 ZuKG; § 10 Abs 1, 4 und 5; § 13 Abs 1, 3 und 5 (Abs 2 und 4 als nicht modelliert genannt). Die Arbeitsunterlagen
enthalten weder die Verordnung nach § 4 FERG noch Rechtssätze; die Suche nach den Gesetzestiteln ergab keine. Nach einzelnen
Bestimmungen und in der Justiz-Judikatur wurde nicht gesucht.

## Erledigung

| Fund | Erledigung |
|---|---|
| Z1 | `Tat` nennt jetzt die Handlung (`vertrieb`, `herstellen`, `einfuehren`, `erwerben`, `innehaben`, `sichVerschaffen`); der Vorsatz der Weitergabe wird nur bei `erwerben` und `innehaben` verlangt (`herstellen_einfuehren_ohne_vorsatz`). |
| F1 | Frage fragt nach der Reichweite und nennt § 3 Abs 5; Befundzeile ergänzt. |
| F2 | §§ 20, 45 Abs 1 und 31 VStG in beiden Köpfen unter „Nicht modelliert“. |
| Z2 | `privat_ausschliesslich_nein` entfällt; § 10 Abs 3 steht als `beteiligterAusgenommen`, die unmittelbare Tat scheitert an der Gewerbsmäßigkeit (`ohne_gewerbsmaessigkeit_nein`). |
| Z3 | Frage nennt das Zugangskontrollgesetz; die Eingabe passt zur Geschichte. |
| F3 | Umbenannt in `zweiVoraussetzungenErfuellt`. |
| F4 | Umbenannt in `istNochZeitversetzt`, Docstring sagt, was `true` heißt. |
| Z4 | Umbenannt in `verboten_ausland_nicht_erfasst`. |
| 4.1, 4.2 | Antworten beginnen mit Ja, Nein oder Das ist offen. |
| 4.3 | Feld `gewerbsmaessig` in § 10 (§ 4 behält `gewerblich`). |
| 4.4 | `ausnahme` statt des falschen Namens; Satz zu §§ 11, 12 neu. |
| 4.5, 4.6 | Sätze zum Geltungsbeginn berichtigt. |
| 4.7 | Kopf sagt, dass keine Funktion die Liste als Eingabe nimmt. |
| 4.8 | `kurzberichtObergrenze` nimmt `andereVereinbarung : Bool`. |
| 4.9 | `bereitstellungFrist` bis 216 Stunden `offen`; Docstring nennt die Voraussetzungen. |
| 4.10 | § 4 Abs 3 unter „Nicht modelliert“. |
| 4.11 | Anmerkung in der früheren Prüfdatei ergänzt. |

Aus der Prüfung der Satzaussagen: ein nicht-trivialer Satz für das Fernseh-Gesetz (`reichweite_monoton`).
