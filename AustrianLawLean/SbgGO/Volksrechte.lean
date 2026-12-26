import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Salzburger Gemeindeordnung 2019: Gemeindeversammlung, Bürgerabstimmung, Bürgerbefragung, Bürgerbegehren

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeindeordnung 2019, Gesetzesnummer `20001240`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Fassung: § 11 (`LSB40023426`), § 12 (`LSB40023427`), § 13 (`LSB40023428`), § 14 (`LSB40023429`), § 15 (`LSB40023430`),
§ 16 (`LSB40023431`).

Zitate (wörtlich, Auszüge):

* **§ 11 Abs 4:** „Wenn dieser Antrag von 10 % der für die Wahl zur Gemeindevertretung Wahlberechtigten unterstützt wird, muss
  eine Gemeindeversammlung mit einem Bericht der Bürgermeisterin oder des Bürgermeisters durchgeführt werden.“
* **§ 11 Abs 4 Schlusssatz:** „Unterschriften, die bei Einbringen des Antrages bereits länger als sechs Monate zurückliegen,
  gelten als nicht beigesetzt.“
* **§ 12 Abs 3 Satz 2:** „Lautet die unbedingte Mehrheit der abgegebenen gültigen Stimmen auf „Nein“, darf der der Abstimmung
  unterzogene Beschluss nicht mehr vollzogen werden.“
* **§ 14 Abs 1 Satz 2:** „Ein Bürgerbegehren, das von mindestens 10 % der für die Wahl zur Gemeindevertretung Wahlberechtigten
  unterzeichnet worden ist, ist einer Bürgerabstimmung (§ 12) zu unterziehen.“
* **§ 15 Abs 2:** „Der Tag der Bürgerabstimmung muss ein Sonntag oder gesetzlicher Feiertag innerhalb von drei Monaten nach
  Kundmachung der Verordnung gemäß Abs 1 sein.“

## Geltungsbeginn

§§ 11 bis 16 gelten in der modellierten Fassung ab 1. Jänner 2020. Funktionen mit Stichtag antworten für frühere Tage mit
`none`. Für 2020 und 2021 brauchte keine Gemeindeversammlung (§ 11) durchgeführt zu werden, auch keine beantragte (§ 76 Abs 6 und
7).

## Rechtsprechung

Abfragen am 26. Dezember 2026 (RIS-API, VwGH und VfGH: Norm ‚Sbg GdO‘ § 14 und ‚GdO Slbg 2019‘ §§ 11 und 14, Suchworte
‚Bürgerbegehren‘: 0 Treffer; LVwG auch in den Entscheidungstexten):

* **LVwG Salzburg 7. 7. 2022, 405-10/1187/1/4-2022** (ECLI:AT:LVWGSA:2022:405.10.1187.1.4.2022): »Ein Verbesserungsverfahren
  nach § 14 Abs 4 GdO 2019 ist nur für den Fall vorgesehen, wenn die erforderliche Anzahl an Unterstützern deshalb nicht
  erreicht wurde, weil Unterschriften von Personen geleistet wurden, die hierzu nicht berechtigt waren.« Keine Nachfrist, wenn
  die Zahl auch bei Ersatz dieser Unterschriften nicht erreicht wäre. So rechnet `begehrenNachfristZuSetzen`.

## Befunde

* Die Nachfrist zur Ergänzung von Unterschriften gibt es beim Bürgerbegehren nur, wenn die Zahl an Unterschriften
  Nichtberechtigter fehlt (§ 14 Abs 4 Satz 3), bei der Gemeindeversammlung dagegen immer, wenn gültige fehlen (§ 11 Abs 5 Satz 3)
  (`nachfrist_unterschied`).

## Lesarten

* „von 10 % … unterstützt“: mindestens 10 %, also `10 · n ≥ w`.
* „länger als sechs Monate zurückliegen“: die Unterschrift zählt, wenn das Einbringen nicht nach dem Tag sechs Monate nach dem
  Unterschriftsdatum liegt. Fällt dieser Tag auf einen Samstag, Sonntag oder Feiertag, ist die Zeit bis zum nächsten Werktag
  `offen`.
* „unbedingte Mehrheit“: mehr als die Hälfte der abgegebenen gültigen Stimmen.
* § 14 Abs 4 Satz 3 nennt die Nachfrist nur für den Fall, dass Unterschriften Nichtberechtigter fehlen. Dass sonst keine zu setzen
  ist, hat das LVwG Salzburg (oben) entschieden; so auch der Vergleich mit § 11 Abs 5 Satz 3, der die Einschränkung nicht hat.

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Unterbrechung und Verlängerung von Fristen) sind nicht berücksichtigt: Für
  Fristen, die zwischen 16. März und 1. Mai 2020 laufen, gibt das Modell keine verlässliche Antwort.
* @nicht-modelliert p11/abs2: Einwendungen und Anregungen sind „in Erwägung zu ziehen“: ohne Maß.
* @nicht-modelliert p11/abs3: ortsübliche Kundmachung und Vorsitz.
* @nicht-modelliert p11/abs6: Bescheid der Gemeindewahlbehörde.
* @nicht-modelliert p12/abs1: Umschreibung der Gegenstände; die Anwendungsfälle stehen in Abs 2.
* @nicht-modelliert p13/abs2: Fassung der Frage.
* @nicht-modelliert p13/abs3: Befragungsgebiet.
* @nicht-modelliert p14/abs2: Pflichtinhalt des Antrags.
* @nicht-modelliert p14/abs5: Bescheid und Zustellung.
* § 50 Abs 2 bis 4 (Misstrauensbeschluss): Antrag, Mehrheit und Folge des Ergebnisses stehen in `SbgGO.Vorstand`; die
  Gemeindeversammlung vor der Abstimmung ist nicht modelliert.
* §§ 17 bis 19 (Durchführung, Kundmachung, Gemeindewahlordnung), § 20 (Ortsumfrage, Bürgerinnen- und Bürgerräte).
-/

-- Modultabelle: §§ 11 bis 16 Sbg GdO | `nachfrist_unterschied`

namespace AustrianLawLean.SbgGO.Volksrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

def beginn : Datum := ⟨2020, 1, 1⟩

/-- Mindestens 10 % der für die Gemeindevertretung Wahlberechtigten. -/
def zehnProzent (n w : Nat) : Wertung := pruefeZahl n w (decide (w ≤ 10 * n))

theorem zehnProzent_grenzen : zehnProzent 200 2000 = .ja ∧ zehnProzent 199 2000 = .nein ∧ zehnProzent 2001 2000 = .offen := by
  decide

/-! ## Unterschriften -/

/-- § 11 Abs 4 und § 14 Abs 3: Eine Unterschrift zählt nicht, wenn sie beim Einbringen länger als sechs Monate zurückliegt. -/
def unterschriftZaehlt (unterschrieben eingebracht : Datum) : Option Wertung :=
  seit beginn eingebracht (binnenMonaten unterschrieben eingebracht 6)

/-! ## § 11: Gemeindeversammlung -/

/-- § 11 Abs 4: Antrag auf eine Gemeindeversammlung.
@key 20001240/p11/abs4 -/
def versammlungVerpflichtend (gueltigeUnterschriften w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag
    (if stichtag.jahr = 2020 ∨ stichtag.jahr = 2021 then .nein else zehnProzent gueltigeUnterschriften w)

/-- § 11 Abs 5 Satz 3: Wird die Zahl nicht erreicht, ist eine Nachfrist von zwei Wochen zur Ergänzung zu setzen (2020 und 2021 nicht, § 76 Abs 6 und 7).
@key 20001240/p11/abs5 -/
def versammlungNachfristZuSetzen (gueltigeUnterschriften w : Nat) (stichtag : Datum) : Option Bool :=
  seit beginn stichtag
    (!(stichtag.jahr = 2020 ∨ stichtag.jahr = 2021) && zehnProzent gueltigeUnterschriften w == .nein)

/-- § 11 Abs 1: Die Gemeindeversammlung berichtet über das abgelaufene Jahr, also jährlich; für 2020 und 2021 brauchte keine
durchgeführt zu werden.
@key 20001240/p11/abs1 -/
def jaehrlicheVersammlungNoetig (stichtag : Datum) : Option Bool :=
  seit beginn stichtag (stichtag.jahr != 2020 && stichtag.jahr != 2021)

/-! ## § 12: Bürgerabstimmung -/

/-- § 12 Abs 2 Z 1 bis 4: Fälle, in denen abzustimmen ist: Misstrauen gegen die Bürgermeisterin oder den Bürgermeister,
gleichzeitiger Beschluss der Gemeindevertretung, der Gemeindevorstehung oder eines Ausschusses, Anordnung durch die
Bürgermeisterin oder den Bürgermeister, Bürgerbegehren mit 10 %.
@key 20001240/p12/abs2 -/
def abstimmungDurchzufuehren (misstrauenAusgesprochen gleichzeitigBeschlossen angeordnet : Bool) (begehrenUnterschriften w : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag <|
    Wertung.oder (Wertung.ofBool (misstrauenAusgesprochen || gleichzeitigBeschlossen || angeordnet))
      (zehnProzent begehrenUnterschriften w)

/-- § 12 Abs 3 Satz 1: In den Fällen des Abs 2 Z 1 bis 3 wird der Beschluss bis zum endgültigen Ergebnis nicht wirksam.
@key 20001240/p12/abs3 -/
def beschlussSchwebt (fallZ1bis3 ergebnisEndgueltig : Bool) : Bool := fallZ1bis3 && !ergebnisEndgueltig

/-- § 12 Abs 3 Satz 2: Bei unbedingter Mehrheit „Nein“ darf der Beschluss nicht mehr vollzogen werden. -/
def vollzugVerboten (nein gueltig : Nat) : Wertung := pruefeZahl nein gueltig (decide (gueltig < 2 * nein))

/-- § 12 Abs 4: Bei unbedingter Mehrheit „Ja“ zu einem Bürgerbegehren ist das Organ binnen eines Monats einzuberufen und der
Gegenstand auf die Tagesordnung zu setzen.
@key 20001240/p12/abs4 -/
def begehrenErfolgreich (ja gueltig : Nat) : Wertung := pruefeZahl ja gueltig (decide (gueltig < 2 * ja))

def einberufungNachBegehrenRechtzeitig (ergebnis einberufen : Datum) : Option Wertung :=
  seit beginn ergebnis (binnenMonaten ergebnis einberufen 1)

/-! ## § 13: Bürgerbefragung -/

/-- § 13 Abs 1 Satz 2: Durchzuführen auf Beschluss der Gemeindevertretung oder Anordnung der Bürgermeisterin oder des
Bürgermeisters.
@key 20001240/p13/abs1 -/
def befragungDurchzufuehren (gemeindevertretungBeschlossen angeordnet : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag (Wertung.ofBool (gemeindevertretungBeschlossen || angeordnet))

/-- § 13 Abs 4: Nach Mehrheit „Ja“ (oder für eine Alternative) hat sich die Gemeindevertretung binnen drei Monaten in
öffentlicher Sitzung zu befassen; keine Übertragung an Gemeindevorstehung oder Ausschuss.
@key 20001240/p13/abs4 -/
def befassungNachBefragung (mehrheit oeffentlicheSitzungGemeindevertretung : Bool) (ergebnis sitzung : Datum) :
    Option Wertung :=
  seit beginn ergebnis <|
    if mehrheit then
      Wertung.und (Wertung.ofBool oeffentlicheSitzungGemeindevertretung) (binnenMonaten ergebnis sitzung 3)
    else .offen

/-! ## § 14: Bürgerbegehren -/

/-- § 14 Abs 1: Ein Begehren mit 10 % ist einer Bürgerabstimmung zu unterziehen.
@key 20001240/p14/abs1 -/
def begehrenZurAbstimmung (gueltigeUnterschriften w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag (zehnProzent gueltigeUnterschriften w)

/-- § 14 Abs 3 Sätze 4 bis 6: Jede Person darf sich nur einmal eintragen; mehrfache Eintragungen zählen als eine.
@key 20001240/p14/abs3 -/
def gezaehlteEintragungen (personen : List Nat) : Nat := personen.eraseDups.length

/-- § 14 Abs 4 Satz 3: Nachfrist von zwei Wochen nur, wenn die Zahl wegen Unterschriften Nichtberechtigter nicht erreicht wird,
also die gültigen Unterschriften zu wenige sind, mit Ersatz der `nichtberechtigt` geleisteten aber genügen würden (LVwG
Salzburg 405-10/1187/1/4-2022).
@key 20001240/p14/abs4 -/
def begehrenNachfristZuSetzen (gueltigeUnterschriften nichtberechtigt w : Nat) (stichtag : Datum) : Option Bool :=
  seit beginn stichtag
    ((zehnProzent gueltigeUnterschriften w == .nein) && (zehnProzent (gueltigeUnterschriften + nichtberechtigt) w == .ja))

/-- § 14 Abs 6: Nach Zustellung des Zulässigkeitsbescheids darf ein entgegenstehender Beschluss nur bei Gefahr in Verzug gefasst
werden und braucht mehr als zwei Drittel der anwesenden Mitglieder.
@key 20001240/p14/abs6 -/
def entgegenstehenderBeschlussMoeglich (gefahrInVerzug : Wertung) (ja anwesend : Nat) : Wertung :=
  Wertung.und gefahrInVerzug (pruefeZahl ja anwesend (decide (2 * anwesend < 3 * ja)))

/-- Beim Bürgerbegehren gibt es die Nachfrist nur wegen Unterschriften Nichtberechtigter. -/
theorem nachfrist_unterschied (n w : Nat) (h : zehnProzent n w = .nein) :
    versammlungNachfristZuSetzen n w ⟨2026, 12, 1⟩ = some true ∧
    begehrenNachfristZuSetzen n 0 w ⟨2026, 12, 1⟩ = some false := by
  refine ⟨?_, ?_⟩
  · unfold versammlungNachfristZuSetzen seit
    rw [h]
    rfl
  · unfold begehrenNachfristZuSetzen seit
    rw [Nat.add_zero, h]
    rfl

example : versammlungNachfristZuSetzen 199 2000 ⟨2026, 12, 1⟩ = some true ∧
    begehrenNachfristZuSetzen 199 0 2000 ⟨2026, 12, 1⟩ = some false :=
  nachfrist_unterschied 199 2000 (by decide)

/-! ## §§ 15 und 16: Ausschreibung und unzulässige Gegenstände -/

/-- § 15 Abs 1: Die Gemeindevertretung ordnet binnen vier Wochen ab Beschlussfassung oder Zustellung des Bescheides an.
@key 20001240/p15/abs1 -/
def anordnungRechtzeitig (ausloeser verordnung : Datum) : Option Wertung :=
  seit beginn ausloeser (binnenTagen ausloeser verordnung 28)

/-- § 15 Abs 2: Sonntag oder Feiertag innerhalb von drei Monaten nach Kundmachung, nicht am Tag einer Wahl zu einem
allgemeinen Vertretungskörper oder zum Bundespräsidenten. Nach einem Misstrauensbeschluss (`misstrauen` ist dessen Tag,
`none`, wenn es um etwas anderes geht) ist die Abstimmung außerdem binnen zwei Monaten nach der Beschlussfassung
durchzuführen (§ 50 Abs 1).
@key 20001240/p15/abs2 -/
def abstimmungstagZulaessig (feiertag wahltag : Bool) (misstrauen : Option Datum) (kundmachung tag : Datum) :
    Option Wertung :=
  seit beginn kundmachung <|
    Wertung.und (Wertung.und (Wertung.ofBool ((tag.wochentag == 6 || feiertag) && !wahltag)) (binnenMonaten kundmachung tag 3))
      (match misstrauen with
        | none => .ja
        | some beschluss => binnenMonaten beschluss tag 2)

/-- § 16: Abgaben, Entgelte und Tarife, Wahlen der Gemeindeorgane, Personalangelegenheiten und Entscheidungen, die individuell
bestimmte Personen betreffen, sind ausgeschlossen.
@key 20001240/p16 -/
def gegenstandZulaessig (abgaben entgelteTarife organwahl personal einzelpersonen : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag (Wertung.ofBool (!abgaben && !entgelteTarife && !organwahl && !personal && !einzelpersonen))

example : unterschriftZaehlt ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .ja ∧
    unterschriftZaehlt ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .nein ∧
    unterschriftZaehlt ⟨2019, 7, 1⟩ ⟨2019, 12, 1⟩ = none := by decide +kernel
example : versammlungVerpflichtend 200 2000 ⟨2026, 12, 1⟩ = some .ja ∧
    versammlungVerpflichtend 200 2000 ⟨2020, 6, 1⟩ = some .nein ∧
    versammlungVerpflichtend 200 2000 ⟨2019, 12, 31⟩ = none ∧
    versammlungNachfristZuSetzen 199 2000 ⟨2021, 6, 1⟩ = some false := by decide +kernel
example : jaehrlicheVersammlungNoetig ⟨2021, 6, 1⟩ = some false ∧
    jaehrlicheVersammlungNoetig ⟨2026, 6, 1⟩ = some true ∧ jaehrlicheVersammlungNoetig ⟨2019, 6, 1⟩ = none := by decide +kernel
example : abstimmungDurchzufuehren false false false 200 2000 ⟨2026, 12, 1⟩ = some .ja ∧
    abstimmungDurchzufuehren false false false 199 2000 ⟨2026, 12, 1⟩ = some .nein ∧
    abstimmungDurchzufuehren true false false 0 2000 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : beschlussSchwebt true false = true ∧ beschlussSchwebt true true = false ∧ beschlussSchwebt false false = false := by
  decide
example : vollzugVerboten 501 1000 = .ja ∧ vollzugVerboten 500 1000 = .nein := by decide
example : begehrenErfolgreich 501 1000 = .ja ∧ begehrenErfolgreich 500 1000 = .nein := by decide
example : einberufungNachBegehrenRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ = some .ja ∧
    einberufungNachBegehrenRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 2⟩ = some .nein := by decide +kernel
example : befragungDurchzufuehren false true ⟨2026, 12, 1⟩ = some .ja ∧
    befragungDurchzufuehren false false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : befassungNachBefragung true true ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = some .ja ∧
    befassungNachBefragung true false ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ = some .nein ∧
    befassungNachBefragung false true ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ = some .offen := by decide +kernel
example : begehrenZurAbstimmung 200 2000 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : gezaehlteEintragungen [1, 2, 1, 3] = 3 := by decide
example : begehrenNachfristZuSetzen 199 1 2000 ⟨2026, 12, 1⟩ = some true ∧
    begehrenNachfristZuSetzen 180 9 2000 ⟨2026, 12, 1⟩ = some false ∧
    begehrenNachfristZuSetzen 200 9 2000 ⟨2026, 12, 1⟩ = some false ∧
    begehrenNachfristZuSetzen 199 1 2000 ⟨2019, 12, 31⟩ = none := by decide +kernel
example : entgegenstehenderBeschlussMoeglich .ja 14 21 = .nein ∧ entgegenstehenderBeschlussMoeglich .ja 15 21 = .ja ∧
    entgegenstehenderBeschlussMoeglich .nein 21 21 = .nein := by decide
example : anordnungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ = some .ja ∧
    anordnungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ = some .nein := by decide +kernel
example : abstimmungstagZulaessig false false none ⟨2026, 9, 1⟩ ⟨2026, 11, 29⟩ = some .ja ∧
    abstimmungstagZulaessig false true none ⟨2026, 9, 1⟩ ⟨2026, 11, 29⟩ = some .nein ∧
    abstimmungstagZulaessig false false none ⟨2026, 9, 1⟩ ⟨2026, 12, 6⟩ = some .nein ∧
    abstimmungstagZulaessig false false (some ⟨2026, 9, 1⟩) ⟨2026, 9, 29⟩ ⟨2026, 12, 13⟩ = some .nein := by decide +kernel
example : gegenstandZulaessig false false false false false ⟨2026, 12, 1⟩ = some .ja ∧
    gegenstandZulaessig true false false false false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.SbgGO.Volksrechte
