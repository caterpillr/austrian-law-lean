import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Landes-Reisegebührenvorschrift: Tagesgebühr, Nächtigungsgebühr, Zuteilungsgebühr, Frist der Reiserechnung

**Landesrecht (Oberösterreich).** Oö. Landes-Reisegebührenvorschrift (Oö. LRGV), Gesetzesnummer 10000426. Fassung: RIS,
Landesrecht Oberösterreich, Abruf am 30. Dezember 2026 für den Stichtag 31. Dezember 2026. Dokumentnummern: § 1 `LOO40016070`,
§ 3 `LOO40025385`, § 10 `LOO40025816`, § 14 `LOO40009869`, § 15 `LOO40025386`, § 19 `LOO40016078`, § 37 `LOO40003869`.

Keine Rechtsauskunft. Siehe README.

Zitate (wörtlich):
* **§ 1 Abs 4 Z 4 Satz 2:** „um je die Hälfte der vollen Tagesgebühr“
* **§ 3 Abs 2a lit a:** „Landesbedienstete, die nach sozialversicherungsrechtlichen Bestimmungen als Arbeiter eingestuft sind“
* **§ 10 Abs 1:** Tabelle der Tagesgebühr und der Nächtigungsgebühr je Gebührenstufe (Beträge siehe unten)
* **§ 14 Abs 1 Satz 1:** „Für je 24 Stunden der Dienstreise gebührt die volle Tagesgebühr.“
* **§ 14 Abs 1 Satz 2:** „Bruchteile bis zu drei Stunden bleiben unberücksichtigt.“
* **§ 14 Abs 1 Satz 3:** „für jede angefangene Stunde“
* **§ 14 Abs 1 Satz 4:** „Die Tagesgebühr wird nach Kalendertagen abgerechnet“
* **§ 14 Abs 2:** „Das Ausmaß der anfallenden Tagesgebühr wird einheitlich nach der Gesamtdauer der Dienstreise festgestellt.“
* **§ 15 Abs 3 Z 2:** „innerhalb einer Fahrzeit von einer Stunde erreicht werden kann“
* **§ 19 Abs 2 Z 1:** „für die ersten 30 Tage der Dienstzuteilung 100% der Tagesgebühr und der Nächtigungsgebühr nach § 10“
* **§ 19 Abs 2 Z 2:** „ab dem 31. Tag der Dienstzuteilung 50 % der Tagesgebühr“
* **§ 19 Abs 3:** „nicht mehr als zwei Stunden“
* **§ 19 Abs 6 Satz 1:** „Liegt der Ort der Dienstzuteilung dem Wohnort des Bediensteten näher als sein Dienstort, so gebührt keine Zuteilungsgebühr.“
* **§ 37 Abs 1 Satz 1:** „bis zum Ende des sechsten Kalendermonates geltend zu machen“
* **§ 37 Abs 2 Satz 1:** „bis zum Ende des sechstfolgenden Kalendermonates“
* **§ 37 Abs 5 Satz 1:** „Eine Nachsicht von der Frist nach Abs. 1 und 2 ist nur zulässig“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fristen des § 37 gelten in der Fassung im Abruf seit 1. September 2002 (`LOO40003869`); die Fassungen davor sind nicht
gelesen, und `fristergebnis` gibt für Ereignisse vor diesem Tag `offen`. Die Beträge in § 10 Abs 1 gelten in der Fassung im Abruf
seit 1. Jänner 2025 (Anmerkung: LGBl. Nr. 15/2025); § 15 hat seit 1. Juni 2023 die Dokumentnummer `LOO40025386`, und der Schlussteil
nennt LGBl. Nr. 79/2024 (nicht gegengeprüft, welche Fassung dort gilt). § 14 gilt seit 1. Oktober 2009 in dieser Fassung, § 19 seit
1. Jänner 2015. Die Funktionen für Zwölftel und Beträge haben kein Datum; für Reisen vor 2025 sind die Beträge deshalb Eingaben und
nicht die des § 10, und die Wortlaute vor diesen Tagen sind nicht gelesen. Die Beträge sind Eingaben, weil § 45 Abs 1 die Landesregierung ermächtigt,
Beträge durch Verordnung anzupassen, auch rückwirkend (§ 45 Abs 3). Kundgemacht sind *LGBl. Nr. 15/2025* (Tages- und Nächtigungsgebühr, in § 10
eingearbeitet) und *LGBl. Nr. 65/2025* (Kilometergeld). Im Landesgesetzblatt wurde seit 2024 keine spätere Verordnung
gefunden (Volltextsuche „Reisegebühren“).

## Rechtsprechung

Am 30. Dezember 2026 im RIS nach dem Titel »Oö. Landes-Reisegebührenvorschrift« gesucht (Vwgh, Lvwg, Vfgh): kein Rechtssatz zu
diesem Gesetz gefunden. Zusätzlich nach den Stichworten ‚Reisegebührenvorschrift‘, ‚Zuteilungsgebühr Dienstzuteilung Landesbediensteter‘,
‚Tagesgebühr Nächtigungsgebühr Reisegebühren‘, ‚Reisekostenvergütung Landesbediensteter Oberösterreich‘ und ‚Reiserechnung Frist
Landesbediensteter‘ (Vwgh, Lvwg, Justiz; Rechtssätze) sowie in den Entscheidungstexten (‚Reisegebührenvorschrift‘, ‚Oö. LRGV‘): jeweils
kein Treffer. Die Suche ist nicht je Paragraph mit Norm-Abfrage wiederholt. Eine Entscheidung, die eine der Bestimmungen unten
auslegt, wäre eine Auslegung im Sinn des Modells und ist nicht geprüft.

## Lesarten und Annahmen

* **Lesart, § 14 Abs 1 (Bruchteil nach vollen 24 Stunden):** Die Zwölftel-Regel bezieht sich auf den Rest der Dienstreisedauer
  nach vollen 24 Stunden (Stunden seit dem Beginn). Der Satz „Dauert eine Dienstreise länger als drei Stunden“ wird auf diesen
  Rest bezogen; sonst müsste jede Dienstreise über 24 Stunden mehr als eine volle Tagesgebühr bekommen.
* **Lesart, § 14 Abs 1 Satz 4 und Abs 2 (Kalendertage und Gesamtdauer):** Das Ausmaß der Tagesgebühr wird „einheitlich nach
  der Gesamtdauer der Dienstreise festgestellt“ (Abs 2). Die Kalendertage des Abs 1 Satz 4 betreffen die Abrechnung, nicht das
  Ausmaß; das Modell rechnet deshalb mit der Gesamtdauer. Bei einem Rest über zwölf Stunden nach vollen 24 Stunden gibt es
  `none`, weil offen ist, wie sich die Höchstzahl von zwölf Zwölfteln je Kalendertag dann auswirkt.
* **Lesart, § 14 Abs 1 (Schwelle drei Stunden):** Ein Rest von genau 180 Minuten bleibt unberücksichtigt (nicht „länger als drei
  Stunden“); 181 Minuten sind vier angefangene Stunden, also vier Zwölftel.
* **Lesart, § 1 Abs 4 Z 4 Satz 1 („soweit“):** Ist die ganze Verpflegung unentgeltlich, entfällt die Tagesgebühr. Sind nur einzelne
  Mahlzeiten unentgeltlich (Satz 2), mindert jede die Tagesgebühr um die Hälfte der vollen Tagesgebühr, auch vom Teilbetrag
  eines Teiltags, nicht unter null (Lesart); die unentgeltliche Unterkunft schließt die Nächtigungsgebühr aus. Ist die ganze
  Verpflegung frei, ist die Tagesgebühr null; für die Nächtigungsgebühr gilt sie trotzdem als „gebührend“ (Lesart, Eingabe
  `tagesgebuehrGebuehrt`).
* **Lesart, § 15 Abs 1 („nur neben der Tagesgebühr“):** Die Nächtigungsgebühr gebührt nur, wenn auch eine Tagesgebühr gebührt.
* **Lesart, § 15 Abs 3 Z 2 („innerhalb einer Fahrzeit von einer Stunde“):** Das Wort „innerhalb“ wird als „höchstens sechzig Minuten“
  gelesen, mit einem Massenbeförderungsmittel (Eingabe); 60 Minuten entfallen die Nächtigungsgebühr, 61 nicht (mit der Ruhezeit-Bedingung wie im Gesetz).
* **Lesart, § 19 Abs 2 (Tag der Zuteilung):** Die Gebühr gilt je Tag der Dienstzuteilung; der erste Tag der Zuteilung ist Tag 1.
  Der Anspruch beginnt nach § 19 Abs 1 mit der Abfahrt im Wohnort. Eine frühere Zuteilung binnen 30 Tagen zählt als Fortsetzung (§ 20 Abs 3; Eingabe).
  Die Prozentsätze sind je Tag anzuwenden.
* **Lesart, § 37 Abs 1 und 2 (Monatsfristen):** Der letzte Monat ist der sechste Kalendermonat nach dem Monat der Beendigung (bzw. nach
  dem Zuteilungsmonat); das Gesetz sagt „bis zum Ende des … Kalendermonates“. Das Modell rechnet in ganzen Monaten.
* **Frist am Monatsende (Werktag):** Das Gesetz sagt nichts zur Verschiebung eines Fristendes auf einen Werktag (§ 33 AVG und
  § 903 ABGB sind hier nicht geprüft). Als Werktag gilt Montag bis Freitag ohne Feiertag; ein Samstag ist kein Werktag im Sinn
  dieser Lesart. Eine Einreichung nach dem letzten Tag des letzten Monats und bis zum ersten Werktag danach (Eingabe) ist
  `offen`, jede spätere verspätet.
* **Frühjahr 2020:** Berührt der Zeitraum von der Beendigung bis zum letzten Monat den März oder April 2020, ist eine
  Einreichung bis drei Monate nach dem Ende `nichtGeregelt`, danach verspätet (Lesart, großzügig). Die Hemmung nach dem
  COVID-19-VwBG und der 1. COVID-19-JuBG ist für Ansprüche gegen den Dienstgeber nicht geprüft.
* **§ 37 Abs 5 (Nachsicht):** Die Nachsicht ist „zulässig“, nicht gewährt. Eine verspätete Einreichung mit glaubhaft gemachtem
  Hindernis ergibt `offen`, bis die Dienstbehörde entschieden hat.

## Befunde

* **Eine Dienstreise, die um 24 Stunden länger dauert, bekommt genau eine volle Tagesgebühr mehr (`zwoelftel_ein_tag_mehr`):**
  Solange der Rest nach vollen 24 Stunden höchstens zwölf Stunden beträgt, ergänzt eine weitere Tagesgebühr die Rechnung um zwölf
  Zwölftel. Das gilt nur unter der Lesart oben.
* **Die Zuteilungsgebühr halbiert sich ab dem 31. Tag der Zuteilung (`zuteilungsProzent_31`);** Entfall und Unterbrechung nach § 20 sind
  nicht modelliert.
* **Außerhalb des Frühjahrs 2020 ist eine Einreichung nach dem ersten Werktag ab dem Fristende verspätet, vorbehaltlich der
  Nachsicht; zwischen Fristende und diesem Werktag ist sie offen (Beispiele in `fristergebnis_beispiel`).**

## Nicht modelliert

* **§ 1 Abs 1 bis 3 (Geltungsbereich, Begriffe):** Ob jemand Landesbediensteter ist, ist Eingabe.
* **§ 1 Abs 4 Z 1 bis 3 (Ausschluss bei ungerechtfertigtem Aufwand, Verletzung der Dienstpflichten, Kostentragung durch Dritte):**
  Wertungen und Tatsachen, die keine Eingabe dieses Moduls sind.
* **§ 2 (Dienstreise, Dienstverrichtung im Dienstort, Dienstzuteilung, Entsendung, Versetzung, Dienstort):** Die Abgrenzungen sind
  Tatsachenfragen; die Wegstrecke von mehr als zwei Kilometern wird nicht gerechnet.
* **§ 3 Abs 1 und 2 (Einreihung nach Dienstart, Lehrer, Schulaufsicht):** Die Stufe ist Eingabe; nur Abs 2a (Landesbedienstete nach
  dem Oö. Gehaltsgesetz 2001) ist als Funktion `stufeGehaltsgesetz2001` modelliert.
* **§ 3a (Fahrtkostenzuschuss), § 4 bis § 9 (Reisekostenvergütung, Massenbeförderung, Bahn, Schiff, Flugzeug, Kilometergeld):**
  eigenes Paket; die Kilometergeldsätze stehen in einer Verordnung (§ 8 Abs 3 Anm.), nicht geprüft.
* **§ 10 Abs 2 (Zuschuss zur Nächtigungsgebühr bei höheren Auslagen):** Die Nachweisprüfung ist Tatsache, die Höhe bis zu 1 000 % ist
  nicht gerechnet.
* **§ 11 (Sonn- und Feiertage, Krankheit auf der Dienstreise), § 12 (Urlaubsunterbrechung), § 13 Abs 1 und 3 (Dauer der Dienstreise,
  Fahrrad):** Keine Funktion; die Dauer ist Eingabe. Die Krankheit ist Tatsache.
* **§ 16 bis § 18 (Reisen in den Wohnort, Dienstverrichtung im Dienstort, Pauschalvergütung):** Eigenes Paket.
* **§ 17a (mehrere Dienstorte, Berechnung nach Fahrzeit von 1,5 Minuten je Kilometer):** eigenes Paket.
* **§ 19 Abs 1, 4 und 7 (Beginn des Anspruchs, Erkrankung während der Zuteilung, Entsendung im Inland):** Abs 5 und Abs 6 (beide
  Sätze) sind modelliert (`zuteilungsgebuehrAnspruch`); § 19 Abs 4 verweist auf § 11 Abs 2 und 3. Der Ausschluss nach § 1 Abs 4 Z 4
  (unentgeltliche Unterkunft) wird bei `zuteilungsBetragCent` nicht geprüft; der Aufrufer muss ihn beachten.
* **§ 41 bis § 44 (Lehrer, Veranstaltungen, Baudienst):** Ausnahmen mit Rechtsfolge, nicht modelliert: § 43 Abs 2 (unentgeltliche
  Verpflegung entfällt die Tagesgebühr für den Kalendertag, unentgeltliche Nächtigung die Nächtigungsgebühr), § 43 Abs 3
  (Einführungskurse ohne Tagesgebühr), § 44 Abs 5 (Vertragsbedienstete: keine Nächtigungsgebühr bei Reisen, die vor 2 Uhr beginnen
  oder nach 2 Uhr enden) und § 44 Abs 6 (Landesbedienstete der Stufe 1 im auswärtigen Baudienst).
* **§ 20, § 21, § 22 (Entfall der Zuteilungsgebühr, Heimfahrt, interne Dienstausbildung):** Eigenes Paket.
* **§ 23 bis § 28 (Auslandsdienstreisen, Auslandsreisezulage):** Eigenes Paket, nicht geprüft.
* **§ 29 bis § 36 (Versetzung, Übersiedlung, Frachtkosten, Umzugsvergütung, Mietzinsentschädigung, Trennungsgebühr):** Eigenes
  Paket. Die Trennungsgebühr und die Frist des § 37 Abs 2 gelten auch dort.
* **§ 37 Abs 2 Satz 2 (Rückrechnung auf den Beginn des Zeitraums):** Ob der Tag tagesgenau oder monatsgenau gewählt wird, sagt der
  Text nicht; deshalb nicht modelliert.
* **§ 37 Abs 1 und 1a (Form und Ort):** Ob eine unterschriebene bzw. elektronisch erstellte Reiserechnung bei der
  Dienststelle vorgelegt wurde, wird nicht geprüft; `einreichung` setzt eine gültige Vorlage voraus.
* **§ 19 Abs 1 Satz 2 (Teiltage der Zuteilung):** `zuteilungsBetragCent` rechnet nur volle Tage.
* **§ 40 (Sonderverfügung):** Bei unbilligem Ergebnis kann mit Zustimmung des Bediensteten anderes verfügt werden; das kann jedes
  Ergebnis dieses Moduls ändern.
* **§ 37 Abs 3 (Vorschuss), § 38 bis § 39 (Verantwortung, Überprüfung und Auszahlung), § 41 bis § 45:** Eigenes Paket bzw. keine
  Rechenregel; § 45 Abs 1 bis 3 (Anpassung der Beträge durch Verordnung) ist im Abschnitt „Geltungsbeginn“ begründet.
* **Art. 3, Art. 8 und Art. 10 (Inkrafttreten, Übergangsrecht):** Art. 10 Abs 2 betrifft Bedienstete der Statutarstädte (nicht
  Landesbedienstete); Art. 8 Abs 3 betrifft andere Dienstgeber (Gemeindebedienstete), die das Gesetz für anwendbar erklären. Beides
  nicht modelliert.
-/

-- Modultabelle: §§ 1, 3, 10, 14, 15, 19, 37 Oö. Landes-Reisegebührenvorschrift (Landesrecht Oberösterreich) | `tagesgebuehr_verpflegung`, `fristergebnis_beispiel`

namespace AustrianLawLean.OoeRGV

open AustrianLawLean.Grundlagen

/-- Gebührenstufen der Tabelle in § 10 Abs 1 (Gebührenstufe 1 und 2). -/
inductive Stufe where
  /-- Gebührenstufe 1: Arbeiter nach dem Sozialversicherungsrecht (§ 3 Abs 2a lit a); nach Abs 1 und 2 auch Schema II und
      Lehrer außerhalb der Stammschule. -/
  | eins
  /-- Gebührenstufe 2: die übrigen Landesbediensteten nach dem Oö. Gehaltsgesetz 2001. -/
  | zwei
  deriving DecidableEq, Repr

/-- § 3 Abs 2a lit a und b: Landesbedienstete, auf die das Oö. Gehaltsgesetz 2001 anzuwenden ist. Arbeiter nach dem
    Sozialversicherungsrecht sind Stufe 1 (Eingabe `arbeiter`). -/
def stufeGehaltsgesetz2001 (arbeiter : Bool) : Stufe :=
  if arbeiter then .eins else .zwei

/-- § 10 Abs 1 (Fassung im Abruf): Tagesgebühr in Cent. `19,200` Euro sind 1 920 Cent, `30,000` Euro sind 3 000 Cent.
    Eingabe, weil § 45 eine Anpassung durch Verordnung erlaubt. -/
def gesetzSatzTagesgebuehr : Stufe → Nat
  | .eins => 1920
  | .zwei => 3000

/-- § 10 Abs 1 (Fassung im Abruf): Nächtigungsgebühr in Cent, `17,000` Euro für beide Stufen. Eingabe wie oben. -/
def gesetzSatzNaechtigung : Nat := 1700

/-- § 14 Abs 1 und 2: Zwölftel der vollen Tagesgebühr für eine Dienstreise von `dauerMinuten` Minuten (Lesart, siehe Kopf).
    Je volle 24 Stunden zwölf Zwölftel; der Rest nach den vollen 24 Stunden: bis 180 Minuten nichts, darüber je angefangene
    Stunde ein Zwölftel (bis 720 Minuten, also höchstens zwölf Zwölftel). Ein Rest über zwölf Stunden ist wegen der Höchstzahl je Kalendertag offen: `none`.
    @key 10000426/p14/abs1/satz1
    @key 10000426/p14/abs1/satz2
    @key 10000426/p14/abs1/satz3
    @key 10000426/p14/abs1/satz4
    @nicht-modelliert 10000426/p14/abs1/satz5: Anmerkung des RIS (Fundstelle).
    @nicht-modelliert 10000426/p14/abs1/satz6: Anmerkung des RIS (Fundstelle).
    @key 10000426/p14/abs2 -/
def zwoelftel (dauerMinuten : Nat) : Option Nat :=
  if dauerMinuten % 1440 ≤ 180 then some (12 * (dauerMinuten / 1440))
  else if dauerMinuten % 1440 ≤ 720 then
    some (12 * (dauerMinuten / 1440) + (dauerMinuten % 1440 + 59) / 60)
  else none

/-- Ein Zwölftel-Betrag in ganzen Cent (`satzCent * z / 12`); ist er nicht ganz, gibt es `none`, weil das Gesetz nicht rundet. -/
def zwoelftelBetrag (satzCent z : Nat) : Option Nat :=
  if (satzCent * z) % 12 = 0 then some (satzCent * z / 12) else none

/-- § 1 Abs 4 Z 4 Satz 1 und 2: Ist die ganze Verpflegung auf der ganzen Reise unentgeltlich, entfällt die Tagesgebühr (Lesart
    „soweit“). `mittag` und `abend` zählen die Mittag- und Abendessen, deren Kosten vom Land oder von der einladenden Stelle
    getragen werden; jedes mindert die Tagesgebühr um die Hälfte der vollen Tagesgebühr. `none`, wenn es mehr Essen als angefangene
    Tage sind (unmögliche Eingabe) oder wenn bei mehr als einem Tag ein Teiltag übrig bleibt: Dann hängt das Ergebnis davon ab,
    auf welchen Tag die Essen fallen. Die Minderung reicht nicht unter null (Lesart). -/
def tagesgebuehrNachVerpflegung (satzCent z : Nat) (verpflegungFrei : Bool) (mittag abend : Nat) : Option Nat :=
  if verpflegungFrei then some 0
  else if mittag = 0 ∧ abend = 0 then zwoelftelBetrag satzCent z
  else if z = 0 then some 0
  else if (z + 11) / 12 < mittag ∨ (z + 11) / 12 < abend then none
  else if 12 < z ∧ z % 12 ≠ 0 then none
  else if satzCent % 2 ≠ 0 then none
  else
    match zwoelftelBetrag satzCent z with
    | some b => some (b - (mittag + abend) * (satzCent / 2))
    | none => none

/-- § 14 und § 1 Abs 4 Z 4: Tagesgebühr in Cent für eine Dienstreise. `none`, wenn Zwölftel oder Betrag nicht bestimmt sind. -/
def tagesgebuehr (satzCent dauerMinuten : Nat) (verpflegungFrei : Bool) (mittag abend : Nat) : Option Nat :=
  match zwoelftel dauerMinuten with
  | some z => tagesgebuehrNachVerpflegung satzCent z verpflegungFrei mittag abend
  | none => none

/-- § 15 Abs 1 und 3, § 1 Abs 4 Z 4 Satz 1: Anspruch auf Nächtigungsgebühr. Sie gebührt nur neben einer Tagesgebühr (Lesart), für
    eine Nacht im Zeitraum 22.00 bis 6.00 Uhr. Sie entfällt, wenn eine Schlafstelle im Massenbeförderungsmittel ersetzt wird oder die
    Kosten im Fahrpreis enthalten sind (Z 1), wenn die Unterkunft unentgeltlich gestellt wird (§ 1 Abs 4 Z 4), oder wenn der
    Dienstort (Wohnort) mit einem Massenbeförderungsmittel in höchstens 60 Minuten erreicht werden kann und die Rückreise keine
    elfstündige Ruhezeit verhindert (Z 2; dann tritt die Reisekostenvergütung an die Stelle). -/
def naechtigungsgebuehrGebuehrt (tagesgebuehrGebuehrt nachtInReise schlafstelleErsetzt unterkunftFrei ruhezeitVerhindert : Bool)
    (fahrzeitMinuten : Nat) : Bool :=
  tagesgebuehrGebuehrt && nachtInReise && !schlafstelleErsetzt && !unterkunftFrei &&
    !(decide (fahrzeitMinuten ≤ 60) && !ruhezeitVerhindert)

/-- § 19 Abs 2: Prozentsatz der Zuteilungsgebühr je Tag der Dienstzuteilung: Tag 1 bis 30 zu 100 Prozent, ab Tag 31 zu 50 Prozent.
    Tag 0 gibt es nicht (`none`). `tag` zählt alle Tage der Zuteilung einschließlich einer früheren Zuteilung, die binnen 30 Tagen
    als Fortsetzung gilt (§ 20 Abs 3; Eingabe). Die 50 Prozent ab dem ersten Tag bei interner Dienstausbildung (§ 22 Abs 2) sind
    nicht modelliert. -/
def zuteilungsProzent (tag : Nat) : Option Nat :=
  if 1 ≤ tag ∧ tag ≤ 30 then some 100
  else if 31 ≤ tag then some 50
  else none

/-- § 19 Abs 2: Zuteilungsgebühr je vollem Tag in Cent (Teiltage nach § 19 Abs 1 Satz 2 nicht gerechnet) (Tagesgebühr und Nächtigungsgebühr, je mit dem Prozentsatz). Ist ein Betrag
    nicht ganz in Cent, gibt es `none`. -/
def zuteilungsBetragCent (tagesSatz naechtSatz prozent : Nat) : Option Nat :=
  if (tagesSatz * prozent) % 100 = 0 ∧ (naechtSatz * prozent) % 100 = 0 then
    some (tagesSatz * prozent / 100 + naechtSatz * prozent / 100)
  else none

/-- § 19 Abs 3: Statt der Zuteilungsgebühr gebühren Fahrtauslagen (Z 1, höchstens die Nächtigungsgebühr) und die Tagesgebühr nach
    Abs 2 (Z 2), wenn die fahrplanmäßige Fahrzeit für Hin- und Rückfahrt nicht mehr als zwei Stunden (120 Minuten) beträgt und die
    Rückfahrt keine elfstündige Ruhezeit verhindert. Modelliert ist nur diese Bedingung; Höhe der Fahrtauslagen nicht gerechnet. -/
def kurzeFahrtStattZuteilung (fahrzeitMinuten : Nat) (ruhezeitVerhindert : Bool) : Bool :=
  decide (fahrzeitMinuten ≤ 120) && !ruhezeitVerhindert

/-- § 19 Abs 5 und 6: Anspruch auf Zuteilungsgebühr. Kein Anspruch in einer Dienststelle im Wohnort (Abs 5). Ist der Zuteilungsort
    dem Wohnort näher als der Dienstort, entfällt die Gebühr, außer bei Zuteilung von einem Zuteilungsort zu einem weiteren
    Zuteilungsort (Abs 6 Satz 2). -/
def zuteilungsgebuehrAnspruch (inWohnortDienststelle zuteilungsortNaeher vonZuteilungsortZuWeiterem : Bool) : Bool :=
  !inWohnortDienststelle && (!zuteilungsortNaeher || vonZuteilungsortZuWeiterem)

/-- Geltungsbeginn der gelesenen Fassung des § 37 (LOO40003869): 1. September 2002. Für Ereignisse davor gibt `fristergebnis`
    `offen`; die Fassungen davor sind nicht gelesen. -/
def geltungsbeginn : Datum := ⟨2002, 9, 1⟩

/-- Letzter Tag des Kalendermonats von `d` (§ 37: „bis zum Ende des … Kalendermonates“). -/
def monatsEnde (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Frühjahr 2020 (Lesart, konservativ): der Zeitraum von der Beendigung bis zum Ende der Frist berührt den 22. März bis
    30. April 2020. -/
def beruehrtFruehjahr2020 (beendigung ende : Datum) : Bool :=
  Datum.le beendigung ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Ergebnis der Prüfung einer Frist nach § 37. `nichtGeregelt`: der Text sagt für diesen Fall nichts (Frühjahr 2020, Lesart
    konservativ). `offen`: das Ende hängt an einer Frage, die der Text nicht beantwortet, oder die Nachsicht ist zu entscheiden,
    oder das Ereignis liegt vor dem Geltungsbeginn (1. September 2002). -/
inductive Fristergebnis where
  /-- Die Einreichung ist innerhalb der Frist. -/
  | rechtzeitig
  /-- Die Einreichung ist nach der Frist. -/
  | verspaetet
  /-- Der Text sagt dafür nichts (Frühjahr 2020, Lesart konservativ). -/
  | nichtGeregelt
  /-- Die Frage ist offen (Fristende an einem Nicht-Werktag, Nachsicht, Ereignis vor dem Geltungsbeginn). -/
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 2 (Lesart, siehe Kopf): Die Frist endet am letzten Tag des sechsten Kalendermonats nach dem Monat der
    Beendigung (Zuteilungsmonat). `werktagAbEnde` ist der erste Werktag ab diesem Tag (Montag bis Freitag ohne Feiertag; der Tag
    selbst, wenn er ein Werktag ist). Nur eine Einreichung nach dem Ende und bis zu diesem Werktag ist `offen`, danach ist sie
    verspätet. Ein Werktag vor dem Ende ist eine unmögliche Eingabe (`offen`). Berührt die Frist das Frühjahr 2020, ist eine
    Einreichung bis drei Monate nach dem Ende `nichtGeregelt` (Lesart, großzügig), danach verspätet.
    `verspaetet` heißt bei Abs 1 das Erlöschen des Anspruchs; bei Abs 2 gebührt die Gebühr nur ab einem früheren Tag,
    dem Tag der Rückrechnung vor der Geltendmachung (nicht modelliert). -/
def fristergebnis (beendigung einreichung werktagAbEnde : Datum) : Fristergebnis :=
  let ende := monatsEnde (beendigung.plusMonate 6)
  if Datum.lt beendigung geltungsbeginn then .offen
  else if Datum.le einreichung ende then .rechtzeitig
  else if beruehrtFruehjahr2020 beendigung ende && Datum.le einreichung (monatsEnde (ende.plusMonate 3)) then .nichtGeregelt
  else if Datum.lt werktagAbEnde ende || Datum.le einreichung werktagAbEnde then .offen
  else .verspaetet

/-- § 37 Abs 5: Eine Nachsicht ist nur zulässig. Eine verspätete Einreichung mit einer Nachsicht (Wertung `ja` oder offen)
    ergibt `offen`, bis die Dienstbehörde entschieden hat; ohne Nachsicht bleibt sie verspätet. -/
def mitNachsicht (f : Fristergebnis) (nachsicht : AustrianLawLean.Grundlagen.Wertung.Wertung) : Fristergebnis :=
  match f with
  | .verspaetet =>
    match nachsicht with
    | .nein => .verspaetet
    | _ => .offen
  | x => x

/-! ## Beispiele und Sätze -/

/-- Beispiel § 14 Abs 1: drei Stunden nichts, darüber vier Zwölftel (180 und 181 Minuten). -/
theorem zwoelftel_grenze_drei_stunden : zwoelftel 180 = some 0 ∧ zwoelftel 181 = some 4 := by
  decide

/-- Beispiel § 14 Abs 1: ein Tag ist zwölf Zwölftel, anderthalb Tage sind 24 (Lesart: Stunden seit dem Beginn). -/
theorem zwoelftel_ein_tag : zwoelftel 1440 = some 12 ∧ zwoelftel 2160 = some 24 ∧ zwoelftel 1440 ≠ zwoelftel 2160 := by
  decide

/-- Grenze § 14 Abs 1: zwölf Stunden Rest sind zwölf Zwölftel, 12 Stunden und eine Minute sind nicht bestimmt (Beginn nötig). -/
theorem zwoelftel_grenze_zwoelf_stunden : zwoelftel 720 = some 12 ∧ zwoelftel 721 = none := by
  decide

/-- Satz § 14 Abs 1 (Befund): Eine Dienstreise, die um 24 Stunden länger dauert, bekommt genau zwölf Zwölftel mehr, wenn der Rest
    nach den vollen 24 Stunden höchstens zwölf Stunden beträgt. Das folgt aus der Lesart im Kopf. -/
theorem zwoelftel_ein_tag_mehr (d : Nat) (h : d % 1440 ≤ 720) :
    zwoelftel (d + 1440) = (zwoelftel d).map (· + 12) := by
  have h1 : (d + 1440) % 1440 = d % 1440 := by omega
  have h2 : (d + 1440) / 1440 = d / 1440 + 1 := by omega
  unfold zwoelftel
  rw [h1, h2]
  split <;> simp_all <;> omega

/-- Beispiel § 1 Abs 4 Z 4: Verpflegung ganz frei gibt keine Tagesgebühr; Mittag- und Abendessen frei mindern die volle Gebühr
    um je die Hälfte; bei zehn Stunden (1 600 Cent) bleiben nach dem Abzug 640 Cent. Drei Tage mit drei freien Mittagessen
    ergeben 45 Euro; zwei Mittagessen an einem Tag und ein Essen bei einem Tag mit Teiltag sind `none`. -/
theorem tagesgebuehr_verpflegung :
    tagesgebuehr 3000 1440 true 0 0 = some 0 ∧
    tagesgebuehr 1920 1440 false 1 1 = some 0 ∧
    tagesgebuehr 1920 1440 false 1 0 = some 960 ∧
    tagesgebuehr 3000 1440 false 0 0 = some 3000 ∧
    tagesgebuehr 1920 600 false 1 0 = some 640 ∧
    tagesgebuehr 3000 4320 false 3 0 = some 4500 ∧
    tagesgebuehr 3000 1440 false 2 0 = none ∧
    tagesgebuehr 3000 2040 false 1 0 = none := by
  decide

/-- Beispiel § 14 Abs 1 und § 10 Abs 1 (Stufe 2, Betrag 30 Euro): ein voller Tag (1 440 Minuten) und 181 Minuten (vier
    Zwölftel, 10 Euro in Stufe 2). -/
theorem tagesgebuehr_stufe_zwei :
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) 1440 false 0 0 = some 3000 ∧
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) 181 false 0 0 = some 1000 := by
  decide

/-- Beispiel § 15 Abs 3 Z 2: 60 Minuten Fahrzeit entfallen die Nächtigungsgebühr (ohne Ruhezeit-Verhinderung), 61 nicht; mit
    verhinderter Ruhezeit bleibt sie. -/
theorem naechtigung_grenze_eine_stunde :
    naechtigungsgebuehrGebuehrt true true false false false 60 = false ∧
    naechtigungsgebuehrGebuehrt true true false false false 61 = true ∧
    naechtigungsgebuehrGebuehrt true true false false true 60 = true := by
  decide

/-- Beispiel § 15 Abs 1: ohne Tagesgebühr gibt es keine Nächtigungsgebühr; ohne Nacht im Zeitraum auch nicht. -/
theorem naechtigung_nur_neben_tagesgebuehr :
    naechtigungsgebuehrGebuehrt false true false false false 120 = false ∧
    naechtigungsgebuehrGebuehrt true false false false false 120 = false ∧
    naechtigungsgebuehrGebuehrt true true false true false 120 = false := by
  decide

/-- Beispiel § 19 Abs 2: Tag 30 zu 100 Prozent, Tag 31 zu 50 Prozent; Tag 0 ist nicht bestimmt. -/
theorem zuteilungsProzent_31 :
    zuteilungsProzent 30 = some 100 ∧ zuteilungsProzent 31 = some 50 ∧ zuteilungsProzent 0 = none := by
  decide

/-- Beispiel § 19 Abs 2 (Stufe 1 und 2, Nächtigung 17 Euro): Tag 1 zu 36,20 Euro (Stufe 1), ab Tag 31 zu 18,10 Euro. -/
theorem zuteilung_betrag :
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .eins) gesetzSatzNaechtigung 100 = some 3620 ∧
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .eins) gesetzSatzNaechtigung 50 = some 1810 ∧
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .zwei) gesetzSatzNaechtigung 50 = some 2350 := by
  decide

/-- Grenze § 19 Abs 3: 120 Minuten Fahrzeit ergeben Fahrtauslagen statt Zuteilungsgebühr, 121 nicht; Ruhezeit-Verhinderung
    entscheidet gegen die Ausnahme. -/
theorem kurzeFahrt_grenze :
    kurzeFahrtStattZuteilung 120 false = true ∧ kurzeFahrtStattZuteilung 121 false = false ∧
    kurzeFahrtStattZuteilung 60 true = false := by
  decide

/-- Beispiel § 19 Abs 5 und 6: in der Dienststelle im Wohnort kein Anspruch; näher gelegene Zuteilungsorte nur beim Wechsel zu
    einem weiteren Zuteilungsort. -/
theorem zuteilungsgebuehrAnspruch_beispiel :
    zuteilungsgebuehrAnspruch true false false = false ∧
    zuteilungsgebuehrAnspruch false true false = false ∧
    zuteilungsgebuehrAnspruch false true true = true ∧
    zuteilungsgebuehrAnspruch false false false = true := by
  decide

/-- Beispiel § 37 Abs 1 (Lesart Monatsfrist): Beendigung am 15. Juli 2027, Ende der Frist am Montag, 31. Jänner 2028. Einreichung am
    20. Jänner ist rechtzeitig, am 1. Februar verspätet. Beendigung am 15. Oktober 2027: Die Frist endet am Sonntag, 30. April
    2028, der erste Werktag danach ist der 2. Mai; bis dahin ist offen, danach ist die Einreichung verspätet. -/
theorem fristergebnis_beispiel :
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 1, 20⟩ ⟨2028, 1, 31⟩ = .rechtzeitig ∧
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 2, 1⟩ ⟨2028, 1, 31⟩ = .verspaetet ∧
    fristergebnis ⟨2027, 10, 15⟩ ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ = .offen ∧
    fristergebnis ⟨2027, 10, 15⟩ ⟨2028, 5, 3⟩ ⟨2028, 5, 2⟩ = .verspaetet ∧
    fristergebnis ⟨2027, 10, 15⟩ ⟨2028, 5, 31⟩ ⟨2028, 5, 2⟩ = .verspaetet := by
  decide +kernel

/-- Beispiel § 37 Abs 1 und 5 (Frühjahr 2020): Beendigung am 10. Jänner 2020, Frist bis 31. Juli 2020. Einreichung am 20. Juli ist
    rechtzeitig, am 5. August nicht geregelt, im Jahr 2023 verspätet. Die Nachsicht macht eine verspätete Einreichung offen, eine
    verneinte lässt sie verspätet. Ein Ereignis vor dem 1. September 2002 ist offen. -/
theorem fristergebnis_fruehjahr2020 :
    fristergebnis ⟨2020, 1, 10⟩ ⟨2020, 8, 5⟩ ⟨2020, 7, 31⟩ = .nichtGeregelt ∧
    fristergebnis ⟨2020, 1, 10⟩ ⟨2020, 7, 20⟩ ⟨2020, 7, 31⟩ = .rechtzeitig ∧
    fristergebnis ⟨2020, 1, 10⟩ ⟨2023, 3, 1⟩ ⟨2020, 7, 31⟩ = .verspaetet ∧
    mitNachsicht .verspaetet .ja = .offen ∧
    mitNachsicht .verspaetet .nein = .verspaetet ∧
    fristergebnis ⟨2002, 8, 1⟩ ⟨2002, 9, 10⟩ ⟨2003, 2, 28⟩ = .offen := by
  decide +kernel

end AustrianLawLean.OoeRGV
