import AustrianLawLean.GKTG.Amtshandlungen

/-!
# Gerichtskommissionstarif: unvollendete Amtshandlungen, Nebenansprüche, Anerbenrecht, Rechtshilfe und Übergang (§§ 1, 2, 8 bis 10, 12 Abs 3, 19, 20, 22, 25 GKTG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Gerichtskommissionstarifgesetz (GKTG), BGBl. Nr. 108/1971,
Gesetzesnummer `10002206`: § 1 (`NOR40095045`, ab 1. 1. 2008), § 2 (`NOR12028899`, ab 1. 4. 1971), § 8 (`NOR40095050`,
ab 1. 1. 2008), § 9 (`NOR40095052`, ab 1. 1. 2008), § 10 (`NOR12028907`, ab 1. 4. 1971), § 12 (`NOR40095055`, ab 1. 8. 2008),
§ 19 (`NOR40095067`, ab 1. 1. 2008), § 20 (`NOR40095068`, ab 1. 1. 2008), § 22 (`NOR40173200`, ab 17. 8. 2015), § 25
(`NOR12028922`, ab 1. 4. 1971).
Frühere Fassungen: § 8 (`NOR12028905`, Abs 1 nur für ‚aufgetragene‘ Amtshandlungen), § 9 (`NOR12028906`, nur
Notariatstarif), § 19 (`NOR12028916`, ‚gesondert aufgetragen‘), § 20 (`NOR12028917`, ‚Teilinventare‘). Die Fassungen der §§ 8, 9,
19 und 20 ab 1. 1. 2008 gelten nach Art. XVII § 17 BGBl. I Nr. 111/2007 für Tätigkeiten nach dem 31. Dezember 2007 (Wortlaut
aus dem Bundesgesetzblatt, wie in `GKTG/Amtshandlungen.lean` wiedergegeben).

Zitate:
* **§ 1 Abs 1 GKTG:** „Die Notare haben für die Amtshandlungen, die sie als Gerichtskommissäre zu besorgen haben, Anspruch auf
  Gebühren nach diesem Bundesgesetz. Diese Gebühren sind auf ihren Antrag vom Gericht zu bestimmen; im Antrag sind die
  Gebühren einzeln zu verzeichnen.“
* **§ 2 GKTG:** „Die tarifmäßige Gebühr enthält die Entlohnung für alle gewöhnlich mit Amtshandlungen gleicher Art verbundenen
  Verrichtungen und Vorarbeiten am Amtssitz des Notars einschließlich der Kanzleiarbeiten.“
* **§ 8 GKTG:** „(1) Bleiben Amtshandlungen ohne Verschulden des Notars unvollendet, so hat der Notar Anspruch auf eine
  seiner Tätigkeit und dem Wert des Gegenstandes entsprechende Gebühr. (2) Für eine aus Verschulden des Notars unwirksam oder
  unvollendet gebliebene Amtshandlung ist keine Gebühr zu entrichten.“
* **§ 9 GKTG:** „Neben den Gebühren nach diesem Bundesgesetz hat der Notar Anspruch auf Entlohnung 1. nach dem
  Notariatstarifgesetz, a) für die Gebarung mit Geld, Wertpapieren, Sparbüchern und Wertsachen und b) für die Zeit, die für den
  Weg bei Amtshandlungen außerhalb der Kanzlei oder außerhalb der für die Abhandlung von Amtstagen bestimmten Räume
  erforderlich ist, wenn diese Amtshandlungen nur auf Verlangen einer Partei außerhalb der Kanzlei oder der genannten Räume
  vorgenommen werden; 2. nach dem Rechtsanwaltstarifgesetz für Verbücherungen gemäß § 182 Abs. 2 AußStrG.“
* **§ 10 GKTG:** „(1) Die Gerichtsgebühren, die Stempel- und Rechtsgebühren und die Postgebühren sowie die angemessenen Kosten
  notwendiger Ermittlungen, die auf Ersuchen des Notars vorgenommen worden sind, ferner die Fahrtauslagen, die
  Verpflegungsmehrkosten, die Übernachtungskosten und sonstige Barauslagen sowie die Umsatzsteuer sind stets zu ersetzen. (2)
  Der Beschluß, mit dem die Gebühr des Notars bestimmt wird, hat auch die Verpflichtung zum Ersatz der sonstigen Gebühren, der
  Barauslagen und der Umsatzsteuer zu umfassen.“
* **§ 12 Abs 3 GKTG:** „Bei Amtshandlungen nach anerbenrechtlichen Vorschriften sind für die Berechnung der Gebühr der Wert des
  erbhoffreien Vermögens und der Übernahmspreis zusammenzurechnen.“
* **§ 19 GKTG** (zweiter Satz): „Dies gilt sinngemäß, wenn bei einem Verlassenschaftsverfahren außer im Fall des § 20 mehr als
  ein Gerichtskommissär einschreitet.“
* **§ 20 GKTG:** „Werden im Rechtshilfeweg Schätzungen von ersuchten Notaren vorgenommen, die mehr als ein Drittel des Wertes
  der Verlassenschaftsmasse ergeben, so ist die Gebühr des ersuchenden Notars nach dem § 13 beziehungsweise dem § 17 um die
  Hälfte der sich im Regelfall für die Schätzung ergebenden Gebühren des ersuchten Notars zu kürzen.“
* **§ 22 Abs 1 Z 1 GKTG:** „Errichtung eines Inventars, Verfassung einer Rechnung, eines Ausweises, Durchführung einer
  Vermögensteilung 40 vH; der § 17 letzter Halbsatz und der § 20 gelten sinngemäß;“
* **§ 25 GKTG:** „(1) Dieses Bundesgesetz ist auf diejenigen Amtshandlungen anzuwenden, die nach seinem Inkrafttreten beendet
  werden. (2) Für Amtshandlungen, die zwischen dem 1. September 1970 und dem Inkrafttreten dieses Bundesgesetzes beendet
  worden sind und für die die Gebühr des Notars noch nicht rechtskräftig bestimmt worden ist, sind die Bestimmungen der
  Verordnung des Bundesministeriums für Justiz vom 31. Oktober 1947, BGBl. Nr. 261, über den Tarif für die Entlohnung der Notare
  als Beauftragte des Gerichtes in der am 31. August 1970 geltenden Fassung anzuwenden.“

## Geltungsbeginn

Das GKTG trat am 1. April 1971 in Kraft (§ 24 Abs 1) und gilt für Amtshandlungen, die danach beendet werden (§ 25). §§ 2, 10
und 25 stehen seither unverändert im RIS; § 1 und § 12 Abs 3 lauteten in den gelesenen früheren Fassungen (bis 2007, bei § 12
auch bis 31. 7. 2008) in der hier abgebildeten Regel gleich; § 22 Abs 1 Z 1 ebenfalls (40 vH). Die §§ 8, 9, 19 und 20 sind
ab den Tätigkeiten nach dem 31. Dezember 2007 in der hier abgebildeten Fassung; die Funktionen nehmen den *stichtag*.

## Rechtsprechung

* **LG Eisenstadt 21. 1. 2005, 13 R 7/05k** (RES0000064, `ECLI:AT:LG00309:2005:RES0000064`; Landesgericht als Rekursgericht,
  kein Höchstgericht): »Ist dem Gerichtskommissär vorzuwerfen, dass eine Liegenschaft in der ursprünglichen
  Verlassenschaftsabhandlung nicht einbezogen wurde, dürfen dem Erben daraus keine Mehrkosten betreffend den Gebührenanspruch
  des Gerichtskommissärs entstehen.« Satz: `verschuldeter_nachtrag_deckelt` (**Anwendung**: Der Rechtssatz sagt nicht, wie die
  Mehrkosten zu messen sind; das Modell nimmt die Gebühr des gemeinsamen Verfahrens als Vergleich).
* Abgefragt am 25. 12. 2026 (OGD-Schnittstelle, Justiz): Normen ‚GKTG §8‘ (RES0000064), ‚§9‘, ‚§19‘, ‚§20‘, ‚§25‘ (je 0
  Treffer), ‚§10‘ (RES0000086, zur Verfahrenshilfe), ‚GKTG‘ (12 Rechtssätze).

## Befunde

* **§ 8 Abs 1 gibt keinen Betrag** (`Unvollendet.entsprechend`): Wie hoch die ‚entsprechende‘ Gebühr ist, sagt das Gesetz nicht.
* **Eine ohne Verschulden unwirksam gebliebene Amtshandlung regelt § 8 nicht** (`unwirksam_ohne_verschulden_nicht_geregelt`):
  Abs 1 nennt nur ‚unvollendet‘, Abs 2 nur den verschuldeten Fall.
* **§ 19 Satz 2 und § 20 schließen sich aus:** Wo Schätzungen im Rechtshilfeweg mehr als ein Drittel der Masse ergeben, gilt für
  mehrere Gerichtskommissäre nicht die Deckelung, sondern die Kürzung des § 20 (`mehrere_im_fall_20`; ‚Fall des § 20‘
  als mehr als ein Drittel ist eine **Lesart**).

## Nicht modelliert

* Die Höhe der Entlohnung nach dem Notariatstarifgesetz und dem Rechtsanwaltstarifgesetz (`NTG`, `RATG`).
* Die Höhe der ‚entsprechenden‘ Gebühr nach § 8 Abs 1 und wann eine Amtshandlung unwirksam ist.
* § 20 in der Fassung vor 2008 (Teilinventare): Die Funktion gibt `none`.
* § 24 Abs 1 und 2 (Inkrafttreten und Aufhebung), § 26 (Vollziehung), Art. XVI (Umsetzung von Gemeinschaftsrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 8 bis 10, 12 Abs 3, 19, 20, 22 Abs 1 Z 1, 25 GKTG, LG Eisenstadt RES0000064 | `uebergang_grenzen`, `rechtshilfe_drittel`, `verschuldeter_nachtrag_deckelt`

namespace AustrianLawLean.GKTG.Sonderfaelle

open Tarif Amtshandlungen
open Grundlagen
open Grundlagen.Wertung

/-! ## § 25: Übergang -/

/-- Welches Recht auf eine Amtshandlung anzuwenden ist. -/
inductive Recht where
  /-- Das GKTG (§ 25 Abs 1). -/
  | gktg
  /-- Der Tarif der Verordnung BGBl. Nr. 261/1947, Stand 31. 8. 1970 (§ 25 Abs 2). -/
  | verordnung1947
  /-- § 25 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 25 GKTG; *stichtag*: Tag, an dem die Amtshandlung beendet wurde. „nach seinem Inkrafttreten“ zählt den 1. April 1971 mit, an
    dem das Gesetz von Beginn an gilt (**Lesart**). *bestimmt*: Die Gebühr war beim Inkrafttreten schon rechtskräftig
    bestimmt (Zeitbezug: **Lesart**). Dass der 1. September 1970 zum Zeitraum „zwischen“ zählt, ist ebenfalls eine
    **Lesart**. -/
def recht25 (stichtag : Datum) (bestimmt : Bool) : Recht :=
  if Datum.le ⟨1971, 4, 1⟩ stichtag then .gktg
  else if Datum.le ⟨1970, 9, 1⟩ stichtag && !bestimmt then .verordnung1947
  else .nichtGeregelt

/-- **§ 25 an den Grenztagen:** Beendet am 31. 3. 1971 und noch nicht bestimmt: Verordnung 1947; am 1. 4. 1971: GKTG. Am 31. 8.
    1970 regelt § 25 nichts, am 1. 9. 1970 schon; eine schon rechtskräftig bestimmte Gebühr erfasst Abs 2 nicht. -/
theorem uebergang_grenzen :
    recht25 ⟨1971, 4, 1⟩ false = .gktg ∧ recht25 ⟨1971, 3, 31⟩ false = .verordnung1947 ∧
    recht25 ⟨1970, 9, 1⟩ false = .verordnung1947 ∧ recht25 ⟨1970, 8, 31⟩ false = .nichtGeregelt ∧
    recht25 ⟨1971, 3, 31⟩ true = .nichtGeregelt ∧ recht25 ⟨1971, 4, 1⟩ true = .gktg := by decide

/-! ## § 1 und § 2: Antrag und Umfang der tarifmäßigen Gebühr -/

/-- § 1 Abs 1 Satz 2 GKTG: Die Gebühren sind auf Antrag des Notars vom Gericht zu bestimmen. Ohne Antrag: `.nein`. Mit einem
    Antrag, der die Gebühren einzeln verzeichnet: `.ja`. Fehlt die Einzelverzeichnung, nennt § 1 keine Folge („im Antrag sind
    die Gebühren einzeln zu verzeichnen“ ist eine Ordnungsvorschrift): `.offen`. -/
def antragBestimmbar (antragGestellt einzelnVerzeichnet : Bool) : Wertung :=
  if !antragGestellt then .nein else if einzelnVerzeichnet then .ja else .offen

theorem antrag_einzeln : antragBestimmbar true true = .ja ∧ antragBestimmbar true false = .offen ∧
    antragBestimmbar false true = .nein := ⟨rfl, rfl, rfl⟩

/-- § 2 GKTG: Ist eine Verrichtung mit der tarifmäßigen Gebühr abgegolten? Die Voraussetzungen sind Wertungen: gewöhnlich mit
    Amtshandlungen gleicher Art verbunden, und am Amtssitz des Notars einschließlich Kanzlei. `.ja`: abgegolten; `.nein`: § 2
    deckt sie nicht (ob sie sonst vergütet wird, sagt § 2 nicht). -/
def inGebuehrEnthalten (gewoehnlichVerbunden amAmtssitz : Wertung) : Wertung := Wertung.und gewoehnlichVerbunden amAmtssitz

example : inGebuehrEnthalten .ja .ja = .ja ∧ inGebuehrEnthalten .ja .nein = .nein ∧ inGebuehrEnthalten .offen .ja = .offen := by
  decide

/-! ## § 8: unvollendete und unwirksame Amtshandlungen -/

/-- Wie die Amtshandlung endete. -/
inductive Vollendung where
  /-- Vollendet und wirksam. -/
  | vollendet
  /-- Unvollendet geblieben. -/
  | unvollendet
  /-- Unwirksam geblieben. -/
  | unwirksam
  deriving DecidableEq, Repr

/-- Die Folge für die Gebühr. -/
inductive Unvollendet where
  /-- Die Gebühr nach dem Tarif (§ 8 greift nicht). -/
  | tarif
  /-- Eine der Tätigkeit und dem Wert des Gegenstandes entsprechende Gebühr (§ 8 Abs 1); ihre Höhe sagt das Modell nicht. -/
  | entsprechend
  /-- Keine Gebühr (§ 8 Abs 2). -/
  | keine
  /-- § 8 regelt den Fall nicht. -/
  | nichtGeregelt
  /-- Die Wertung zum Verschulden ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 8 GKTG. *stichtag*: Tag der Tätigkeit. *aufgetragen*: Die Amtshandlung war aufgetragen (nur bis Ende 2007 verlangt).
    Vor dem 1. 4. 1971 sagt das Modell nichts (`none`, § 25). -/
def paragraph8 (stichtag : Datum) (aufgetragen : Bool) (v : Vollendung) (verschulden : Wertung) : Option Unvollendet :=
  if Datum.lt stichtag ⟨1971, 4, 1⟩ then none
  else some <|
    match v with
    | .vollendet => .tarif
    | .unvollendet =>
      match verschulden with
      | .ja => .keine
      | .nein => if Datum.lt stichtag ⟨2008, 1, 1⟩ && !aufgetragen then .nichtGeregelt else .entsprechend
      | .offen => .offen
    | .unwirksam =>
      match verschulden with
      | .ja => .keine
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- **§ 8 Abs 2: Verschuldet unvollendet oder unwirksam heißt keine Gebühr,** für alle Tage ab dem 1. April 1971, mit und ohne
    Auftrag. -/
theorem verschulden_keine_gebuehr (t : Datum) (a : Bool) (h : Datum.lt t ⟨1971, 4, 1⟩ = false) :
    paragraph8 t a .unvollendet .ja = some .keine ∧ paragraph8 t a .unwirksam .ja = some .keine := by
  unfold paragraph8; simp [h]

/-- **Ohne Verschulden unwirksam: § 8 schweigt** (kein Anspruch nach Abs 1, kein Entfall nach Abs 2). -/
theorem unwirksam_ohne_verschulden_nicht_geregelt (t : Datum) (a : Bool) (h : Datum.lt t ⟨1971, 4, 1⟩ = false) :
    paragraph8 t a .unwirksam .nein = some .nichtGeregelt := by
  unfold paragraph8; simp [h]

example : paragraph8 ⟨2007, 12, 31⟩ false .unvollendet .nein = some .nichtGeregelt ∧
    paragraph8 ⟨2008, 1, 1⟩ false .unvollendet .nein = some .entsprechend ∧
    paragraph8 ⟨2007, 12, 31⟩ true .unvollendet .nein = some .entsprechend ∧
    paragraph8 ⟨1971, 3, 31⟩ true .unvollendet .ja = none ∧ paragraph8 ⟨1971, 4, 1⟩ true .unvollendet .ja = some .keine ∧
    paragraph8 ⟨2026, 12, 25⟩ true .unvollendet .offen = some .offen ∧
    paragraph8 ⟨2026, 12, 25⟩ true .vollendet .ja = some .tarif := by decide

example : paragraph8 ⟨2026, 12, 25⟩ true .unwirksam .ja = some .keine :=
  (verschulden_keine_gebuehr ⟨2026, 12, 25⟩ true (by decide)).2

example : paragraph8 ⟨2026, 12, 25⟩ true .unwirksam .nein = some .nichtGeregelt :=
  unwirksam_ohne_verschulden_nicht_geregelt ⟨2026, 12, 25⟩ true (by decide)

/-! ## § 8 Abs 2 und die verschuldete Nachtragsabhandlung (LG Eisenstadt) -/

/-- Die höchste Gebühr für eine Nachtragsabhandlung, die der Gerichtskommissär selbst verschuldet hat: Alt- und Nachtragsgebühr
    zusammen dürfen nicht höher sein als die Gebühr, wäre alles von Anfang an einbezogen worden (**Anwendung** des Rechtssatzes
    RES0000064, »keine Mehrkosten«; nach der Differenz der Gebühren nach § 13 Abs 1 bemessen, **Lesart**). -/
def deckelNachtrag (st : Stand) (alt neu : Nat) : Nat := gebuehr13 st (alt + neu) - gebuehr13 st alt

/-- Die höchste Gebühr für die verschuldete Nachtragsabhandlung: die Gebühr auf das neue Vermögen (§ 12 Abs 1), höchstens aber
    der Deckel aus den Mehrkosten. Der Rechtssatz erging vor der Fassung 2007 des § 12 Abs 1 (**Anwendung**). -/
def nachtragVerschuldet (st : Stand) (alt neu : Nat) : Nat := min (gebuehr13 st neu) (deckelNachtrag st alt neu)

/-- **Keine Mehrkosten:** Die schon bestimmte Gebühr und die verschuldete Nachtragsgebühr sind zusammen höchstens die Gebühr
    des gemeinsamen Verfahrens, und die Nachtragsgebühr ist nie höher als die nach § 12 Abs 1; für jeden Stand und alle
    Werte. -/
theorem verschuldeter_nachtrag_deckelt (st : Stand) (alt neu : Nat) :
    gebuehr13 st alt + nachtragVerschuldet st alt neu ≤ gebuehr13 st (alt + neu) ∧
    nachtragVerschuldet st alt neu ≤ gebuehr13 st neu := by
  have := gebuehr13_monoton st (b := alt) (b' := alt + neu) (by omega)
  unfold nachtragVerschuldet deckelNachtrag; omega

/-- Beide Grenzen wirken: Bei 100 000 und 5 000 Euro der Deckel (55,40 statt 585,50 Euro), bei 5 050 und 50 Euro die Gebühr nach
    § 12 Abs 1 (17,10 statt 202,10 Euro). -/
theorem nachtrag_verschuldet_beispiele :
    nachtragVerschuldet .vo2023 10000000 500000 = 5540 ∧ deckelNachtrag .vo2023 505000 5000 = 20210 ∧
    nachtragVerschuldet .vo2023 505000 5000 = 1710 := by decide

example : nachtragVerschuldet .vo2023 10000000 15000000 ≤ gebuehr13 .vo2023 15000000 :=
  (verschuldeter_nachtrag_deckelt .vo2023 10000000 15000000).2

/-! ## § 9: Entlohnung neben den Gebühren -/

/-- Nach welchem Tarif eine Verrichtung zusätzlich entlohnt wird. -/
inductive Zusatztarif where
  /-- Notariatstarifgesetz. -/
  | ntg
  /-- Rechtsanwaltstarifgesetz. -/
  | ratg
  deriving DecidableEq, Repr

/-- Die Verrichtungen, die § 9 nennt. -/
inductive Verrichtung where
  /-- § 9 Z 1 lit a: Gebarung mit Geld, Wertpapieren, Sparbüchern und Wertsachen. -/
  | gebarung
  /-- § 9 Z 1 lit b: Wegzeit. *ausserhalb*: außerhalb der Kanzlei und der für Amtstage bestimmten Räume; *nurAufVerlangen*:
      nur auf Verlangen einer Partei dort vorgenommen. -/
  | wegzeit (ausserhalb nurAufVerlangen : Bool)
  /-- § 9 Z 2: Verbücherung nach § 182 Abs 2 AußStrG. -/
  | verbuecherung
  deriving DecidableEq, Repr

/-- § 9 GKTG für eine Tätigkeit am Tag *stichtag*. `some none`: § 9 gibt dafür keinen Zusatzanspruch; `some (some x)`: Entlohnung nach
    dem Tarif *x*; `none`: vor dem 1. 4. 1971. Die Verbücherung nach § 182 Abs 2 AußStrG nennt erst die Fassung ab 2008; davor
    sagt § 9 dazu nichts (`some none`). -/
def paragraph9 (stichtag : Datum) : Verrichtung → Option (Option Zusatztarif)
  | v =>
    if Datum.lt stichtag ⟨1971, 4, 1⟩ then none
    else some <|
      match v with
      | .gebarung => some .ntg
      | .wegzeit ausserhalb nurAufVerlangen => if ausserhalb && nurAufVerlangen then some .ntg else none
      | .verbuecherung => if Datum.lt stichtag ⟨2008, 1, 1⟩ then none else some .ratg

/-- **Wegzeit nur bei beidem:** außerhalb *und* nur auf Verlangen; Verbücherung erst seit 2008. -/
theorem paragraph9_grenzen :
    paragraph9 ⟨2026, 12, 25⟩ (.wegzeit true true) = some (some .ntg) ∧
    paragraph9 ⟨2026, 12, 25⟩ (.wegzeit true false) = some none ∧
    paragraph9 ⟨2026, 12, 25⟩ (.wegzeit false true) = some none ∧
    paragraph9 ⟨2007, 12, 31⟩ .verbuecherung = some none ∧
    paragraph9 ⟨2008, 1, 1⟩ .verbuecherung = some (some .ratg) ∧
    paragraph9 ⟨1971, 3, 31⟩ .gebarung = none ∧ paragraph9 ⟨1971, 4, 1⟩ .gebarung = some (some .ntg) := by decide

/-! ## § 10: Ersatz neben der Gebühr -/

/-- Die Posten des § 10 Abs 1. -/
inductive Auslage where
  /-- Gerichtsgebühren, Stempel- und Rechtsgebühren, Postgebühren. -/
  | gebuehren
  /-- Kosten von Ermittlungen; die Bedingungen sind Eingaben. -/
  | ermittlung (angemessen notwendig : Wertung) (aufErsuchenDesNotars : Bool)
  /-- Fahrtauslagen, Verpflegungsmehrkosten, Übernachtungskosten, sonstige Barauslagen. -/
  | barauslage
  /-- Umsatzsteuer. -/
  | umsatzsteuer
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Ist der Posten zu ersetzen? Die „angemessenen Kosten notwendiger Ermittlungen, die auf Ersuchen des Notars
    vorgenommen worden sind“, wenn angemessen und notwendig. Für Ermittlungen ohne Ersuchen des Notars trägt diese
    Aufzählung nichts; ob sie als „sonstige Barauslagen“ zu ersetzen sind, sagt der Text nicht (`.offen`). Die übrigen Posten
    „stets“. -/
def ersatzfaehig : Auslage → Wertung
  | .gebuehren | .barauslage | .umsatzsteuer => .ja
  | .ermittlung a n e => if e then Wertung.und a n else .offen

/-- **Stets ersatzfähig** sind Gebühren, Barauslagen und Umsatzsteuer; Ermittlungen ohne Ersuchen des Notars sind offen, nicht
    ausgeschlossen. -/
theorem ersatz_ermittlung (a n : Wertung) :
    ersatzfaehig .gebuehren = .ja ∧ ersatzfaehig .barauslage = .ja ∧ ersatzfaehig .umsatzsteuer = .ja ∧
    ersatzfaehig (.ermittlung a n false) = .offen := ⟨rfl, rfl, rfl, rfl⟩

example : ersatzfaehig (.ermittlung .ja .ja true) = .ja ∧ ersatzfaehig (.ermittlung .nein .ja true) = .nein ∧
    ersatzfaehig (.ermittlung .offen .ja true) = .offen := by decide

/-- § 10 Abs 2: Der Gebührenbeschluss muss auch die Ersatzpflicht umfassen. `true`: Das Gebot ist eingehalten (ob Posten zu
    ersetzen waren, entscheidet `ersatzfaehig`). -/
def beschlussUmfasstErsatz (ersatzGeschuldet ersatzImBeschluss : Bool) : Bool := !ersatzGeschuldet || ersatzImBeschluss

theorem beschluss_ersatz : beschlussUmfasstErsatz true false = false ∧ beschlussUmfasstErsatz true true = true ∧
    beschlussUmfasstErsatz false false = true := ⟨rfl, rfl, rfl⟩

/-! ## § 12 Abs 3: Anerbenrecht -/

/-- § 12 Abs 3 GKTG: die Bemessungsgrundlage bei Amtshandlungen nach anerbenrechtlichen Vorschriften (Cent): Wert des
    erbhoffreien Vermögens und Übernahmspreis zusammen. -/
def anerbenGrundlage (erbhoffrei uebernahmspreis : Nat) : Nat := erbhoffrei + uebernahmspreis

/-- **Die Gebühr auf die zusammengerechnete Grundlage ist nie unter der Gebühr auf einen der beiden Teile** (§ 13 Abs 1, kein
    Hof; bei Höfen läge § 13 Abs 2 nahe, dessen Tarif nicht durchwegs steigt, `GKTG.Tarif.landwirtschaft_nicht_monoton`). Ob
    das Zusammenrechnen gegenüber getrennten Gebühren billiger oder teurer ist, hängt von den Werten ab
    (`anerben_beide_richtungen`). -/
theorem anerben_nicht_getrennt (st : Stand) (e u : Nat) :
    gebuehr13 st e ≤ gebuehr13 st (anerbenGrundlage e u) ∧ gebuehr13 st u ≤ gebuehr13 st (anerbenGrundlage e u) :=
  ⟨gebuehr13_monoton st (by unfold anerbenGrundlage; omega), gebuehr13_monoton st (by unfold anerbenGrundlage; omega)⟩

/-- Billiger als zwei getrennte Gebühren (100 000 und 150 000 Euro), aber auch teurer (5 090 Euro und 1 Cent, wegen des
    Sprungs des Tarifs bei 5 090 Euro). -/
theorem anerben_beide_richtungen :
    gebuehr13 .vo2023 (anerbenGrundlage 10000000 15000000) <
      gebuehr13 .vo2023 10000000 + gebuehr13 .vo2023 15000000 ∧
    gebuehr13 .vo2023 509000 + gebuehr13 .vo2023 1 < gebuehr13 .vo2023 (anerbenGrundlage 509000 1) := by decide

example : gebuehr13 .vo2023 10000000 ≤ gebuehr13 .vo2023 (anerbenGrundlage 10000000 15000000) :=
  (anerben_nicht_getrennt .vo2023 10000000 15000000).1

/-! ## § 20: Schätzungen im Rechtshilfeweg -/

/-- § 20 GKTG: die Gebühr des ersuchenden Notars (nach § 13 oder § 17, *gebuehr*), wenn die ersuchten Notare Schätzungen über
    *geschaetzt* (Wert, Cent) bei einer Masse *masse* vornahmen und die ihnen dafür im Regelfall zustehenden Gebühren *ersuchte*
    betragen. „mehr als ein Drittel“: genau ein Drittel kürzt nicht. Gekürzt wird um die Hälfte von *ersuchte*, aufgerundet auf
    volle 10 Cent (§ 11, **Lesart**: auf den gekürzten Betrag, nicht auf die Hälfte); nie unter null. Für Tätigkeiten vor dem
    1. 1. 2008 gilt eine andere Fassung (Teilinventare): `none`. -/
def paragraph20 (stichtag : Datum) (gebuehr masse geschaetzt ersuchte : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2008, 1, 1⟩ then none
  else some (if masse < 3 * geschaetzt then aufZehnCent (gebuehr - ersuchte / 2) else gebuehr)

/-- **Das Drittel ist die Grenze:** Bis einschließlich einem Drittel der Masse bleibt die Gebühr, darüber wird gekürzt; für alle
    Gebühren, Massen und Schätzwerte (Stichtag 1. Jänner 2026). -/
theorem rechtshilfe_drittel (g m w e : Nat) :
    (3 * w ≤ m → paragraph20 ⟨2026, 1, 1⟩ g m w e = some g) ∧
    (m < 3 * w → paragraph20 ⟨2026, 1, 1⟩ g m w e = some (aufZehnCent (g - e / 2))) := by
  have h : Datum.lt ⟨2026, 1, 1⟩ ⟨2008, 1, 1⟩ = false := by decide
  unfold paragraph20; rw [h]
  constructor
  · intro hw; simp [show ¬ m < 3 * w by omega]
  · intro hw; simp [hw]

example : paragraph20 ⟨2026, 1, 1⟩ 397420 30000000 10000000 60000 = some 397420 ∧
    paragraph20 ⟨2026, 1, 1⟩ 397420 30000000 10000001 60000 = some 367420 ∧
    paragraph20 ⟨2026, 1, 1⟩ 100 3 2 1000 = some 0 ∧ paragraph20 ⟨2007, 12, 31⟩ 397420 3 2 60000 = none ∧
    paragraph20 ⟨2008, 1, 1⟩ 397420 30000000 10000001 60000 = some 367420 := by decide

example : paragraph20 ⟨2026, 1, 1⟩ 1000 300 100 10 = some 1000 := (rechtshilfe_drittel 1000 300 100 10).1 (by decide)

/-! ## § 19 Satz 2: mehrere Gerichtskommissäre -/

/-- § 19 Satz 2 GKTG: Schreiten mehrere Gerichtskommissäre ein, gilt Satz 1 sinngemäß: Vorbehaltlich des § 5 ist die Summe
    ihrer Gebühren auf die Gebühr nach § 13 für das gesamte Verfahren (*deckel*) begrenzt, „außer im Fall des § 20“
    (*rechtshilfeFall*). *erhoeht5*: Mindestens eine Gebühr ist nach § 5 erhöht; wie sich der Vorbehalt dann auswirkt, rechnet
    das Modell nicht (`none`). Im Fall des § 20 sagt § 19 nichts (`none`). Als ‚Fall des § 20‘ nimmt das Modell die Schätzungen
    über mehr als ein Drittel der Masse (**Lesart**; der Text könnte jede Rechtshilfeschätzung meinen). Wie eine Kürzung auf die
    einzelnen Kommissäre verteilt wird, sagt das Gesetz nicht. Vor dem 1. 1. 2008 enthielt § 19 keinen zweiten Satz
    (`none`). -/
def mehrereKommissaere (stichtag : Datum) (rechtshilfeFall erhoeht5 : Bool) (gebuehren : List Nat) (deckel : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨2008, 1, 1⟩ || rechtshilfeFall || erhoeht5 then none else some (min gebuehren.sum deckel)

/-- **Im Fall des § 20 und bei einer Erhöhung nach § 5 sagt die Deckelung nichts,** für jede Aufteilung. -/
theorem mehrere_im_fall_20 (t : Datum) (e : Bool) (gs : List Nat) (d : Nat) :
    mehrereKommissaere t true e gs d = none ∧ mehrereKommissaere t e true gs d = none := by
  unfold mehrereKommissaere; simp

example : mehrereKommissaere ⟨2026, 1, 1⟩ false false [250000, 200000] 397420 = some 397420 ∧
    mehrereKommissaere ⟨2026, 1, 1⟩ false false [100000, 200000] 397420 = some 300000 ∧
    mehrereKommissaere ⟨2026, 1, 1⟩ false true [500000, 100000] 397420 = none ∧
    mehrereKommissaere ⟨2007, 12, 31⟩ false false [100000] 397420 = none ∧
    mehrereKommissaere ⟨2008, 1, 1⟩ false false [100000] 397420 = some 100000 := by decide

example : mehrereKommissaere ⟨2026, 1, 1⟩ true false [100000] 397420 = none :=
  (mehrere_im_fall_20 ⟨2026, 1, 1⟩ false [100000] 397420).1

/-! ## § 22 Abs 1 Z 1: andere Sachen -/

/-- § 22 Abs 1 Z 1 GKTG: 40 vH der Gebühr nach § 13 für Inventar, Rechnung, Ausweis oder Vermögensteilung außerhalb der
    Verlassenschaft (auf 10 Cent aufgerundet, § 11); § 17 letzter Halbsatz und § 20 gelten sinngemäß: Verbundene Schätzungen
    sind nicht gesondert zu entlohnen, die Kürzung im Rechtshilfeweg rechnet `paragraph20`. -/
def andereSache22 (st : Stand) (b : Nat) : Nat := vH 40 (tarif13 st false b)

/-- Dieselbe Höhe wie das Inventar allein im Verlassenschaftsverfahren (§ 17), für jeden Stand und jede Grundlage. -/
theorem andere_sache_wie_inventar (st : Stand) (b : Nat) : andereSache22 st b = einzelgebuehr st false b .inventar := rfl

example : andereSache22 .vo2023 25000000 = 158970 := by decide

end AustrianLawLean.GKTG.Sonderfaelle
