import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# K-WBFG 2017: Förderung von Mietwohnungen und Wohnheimen (§§ 10, 16, 17, 18, 19, 21 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 27. Dezember 2026: § 10 (`LKT40011830`),
§ 16 (`LKT40011836`), § 17 (`LKT40011837`), § 18 (`LKT40011838`), § 19 (`LKT40011839`), alle seit 1. Jänner 2018; § 21
(`LKT40017393`, seit 1. Jänner 2023); frühere Fassung des § 21 (`LKT40011841`, bis 31. Dezember 2022). Quelle: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 10 Abs 1 (`LKT40011830`, Auszug):** „auf die Dauer von höchstens 20 Jahren rückzahlbare Annuitätenzuschüsse gewährt werden“.
* **§ 16 Abs 1 Z 1 (`LKT40011836`, Auszug):** „für die Errichtung von Mietwohnungen im mehrgeschossigen Wohnbau und für die Errichtung von
  Reihenhäusern: a) gemeinnützigen Bauvereinigungen und b) Gemeinden“; Z 2 für Wohnheime: „a) gemeinnützigen Bauvereinigungen, b) Gemeinden
  und Gemeindeverbänden, c) Körperschaften, Personenvereinigungen oder Vermögensmassen, die […] ausschließlich und unmittelbar der Förderung
  kirchlicher, gemeinnütziger oder mildtätiger Zwecke dienen“; Z 3 für Auf-, Zu-, Um- oder Einbauten: „a) gemeinnützigen Bauvereinigungen und b) Gemeinden“.
* **§ 16 Abs 2:** „Die Förderung kann auch Geschäftsräume in geförderten Gebäuden umfassen, wenn sie zur ärztlichen Betreuung oder zur
  Versorgung der Wohnbevölkerung mit Gegenständen des täglichen Bedarfs oder Dienstleistungen des täglichen Lebens erforderlich sind.“
* **§ 17 Abs 1 (`LKT40011837`, Auszug):** „die Nutzfläche jeder Wohnung 130 m², bei mehr als fünf im gemeinsamen Haushalt lebenden Personen
  150 m² nicht übersteigt“; „Vom Erfordernis der Z 1 kann abgesehen werden, wenn es sich um Wohngemeinschaften oder Wohnverbundsysteme
  oder besondere Wohnformen (zB für ältere Menschen oder Menschen mit Behinderung) handelt. Eine Überschreitung und Erhöhung der angemessenen
  Gesamtbaukosten ist in berücksichtigungswürdigen Fällen über Empfehlung des Wohnbauförderungsbeirates zulässig.“
* **§ 17 Abs 3 (Auszug):** „darf die Errichtung von Gebäuden mit mehr als zwei Wohnungen und von Wohnheimen nur unter der Auflage gefördert
  werden, dass die Vergabe von Aufträgen über Bauleistungen nach einheitlichen Vergabevorschriften zu erfolgen hat.“
* **§ 17 Abs 4:** „Gemeinnützigen Bauvereinigungen dürfen Förderungszusicherungen nur unter der Voraussetzung gewährt werden, dass von der
  Landesregierung als Aufsichtsbehörde nach dem Wohnungsgemeinnützigkeitsgesetz festgestellte Mängel, für deren Behebung mit Bescheid eine
  Frist gesetzt wurde, behoben worden sind.“
* **§ 18 Abs 2 (`LKT40011838`):** „Der Förderungskredit für die Errichtung von Mietwohnungen und Wohnheimen beträgt höchstens 80% der
  tatsächlich nachgewiesenen Gesamtkosten, höchstens jedoch 80% der in den Richtlinien der Landesregierung festgesetzten angemessenen
  Gesamtbaukosten.“
* **§ 18 Abs 3 (Auszug):** „Bei Übertragung von Wohnungen in das Wohnungseigentum natürlicher Personen werden allfällig gewährte
  Annuitätenzuschüsse eingestellt und sind gemeinnützigen Bauvereinigungen zur sofortigen Rückzahlung der anteiligen Annuitätenzuschüsse
  einschließlich der Verzinsung verpflichtet.“
* **§ 19 Abs 1 (`LKT40011839`, Auszug):** „ohne Verzug, längstens jedoch zwölf Monate nach Meldung der Vollendung (§ 39 Abs. 1 Kärntner
  Bauordnung 1996), der Landesregierung die Endabrechnung zur Prüfung vorzulegen, wobei in besonders berücksichtigungswürdigen Fällen auf
  Antrag eine Verlängerung der Frist schriftlich genehmigt werden kann.“
* **§ 19 Abs 2 Satz 1:** „Werden die Bestimmungen des Abs. 1 nicht oder nicht fristgerecht erfüllt, kann der gewährte Förderungskredit gemäß
  § 12 gekündigt werden.“
* **§ 21 Abs 2 (`LKT40017393`, Auszug):** „mindestens 5 % der Herstellungskosten gemäß § 13 Abs. 2 Wohnungsgemeinnützigkeitsgesetz aus
  Eigenmitteln aufbringen. Wird dieser Eigenmittelanteil nicht aufgebracht, so ist die Möglichkeit sicherzustellen, dass den Mietern oder
  sonstigen Nutzungsberechtigten nach fünfjähriger Miet- oder Nutzungsdauer über deren Antrag das Wohnungseigentum gemäß § 15b
  Wohnungsgemeinnützigkeitsgesetz zu übertragen ist.“ In der Fassung bis 31. Dezember 2022 (`LKT40011841`): „nach zehnjähriger Miet- oder
  Nutzungsdauer“.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2018 in Kraft (§ 50 Abs 1). Für Bauvorhaben nach dem III. Abschnitt entscheidet das Wohnbauprogramm (§ 50 Abs 7):
Vorhaben in den Programmen 2018 und später fallen unter dieses Gesetz. §§ 10 und 16 bis 19 rechnen nur das geltende Recht für diese
Vorhaben. Eine Ausnahme macht § 50 Abs 12 Satz 2: § 18 Abs 3 gilt auch für vor 2018 beantragte Förderungen und für Vorhaben früherer
Programme; `uebertragung` hat deshalb keine Sperre. § 17 Abs 3 gilt nach § 50 Abs 8 nicht für schon vor dem 1. Jänner 2018 durch einen
außenwirksamen Akt des Auftraggebers eingeleitete Vergabeverfahren (`Antrag.verfahrenVorInkrafttreten`). Die Novelle LGBl. Nr. 115/2022 (in Kraft seit 1. Jänner 2023), die die Frist des § 21 Abs 2 von zehn auf fünf Jahre verkürzte, hat
dafür keine Übergangsbestimmung (`kaufoption`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur --suchworte "Kärntner Wohnbauförderungsgesetz 2017"` beim `Vwgh` (0 Treffer) und beim
`Lvwg` (24 Treffer, keiner mit dem K-WBFG unter den Normen), „Kärntner Wohnbauförderungsgesetz“ bei `Justiz` (0 Treffer). Kein
Rechtsprechungssatz zu diesen Bestimmungen.

## Befunde

* **Mietwohnungen und Reihenhäuser bauen für die Förderung nur gemeinnützige Bauvereinigungen und Gemeinden** (`miete_nur_gbv_gemeinde`):
  Ein Gemeindeverband wird nur bei Wohnheimen gefördert.
* **Der Förderungskredit ist doppelt gedeckelt** (`kredit_deckel`): 80 % der nachgewiesenen und 80 % der angemessenen Kosten; die kleinere
  Grenze gilt.
* **Die Frist der Kaufoption wurde 2023 verkürzt** (`option_2022_2023`): Ab einem Antrag 2023 sind es fünf Jahre; für frühere Anträge lässt das
  Modell offen, ob fünf oder zehn.

## Lesarten

* **Rundung des Kredits:** Der Höchstbetrag von 80 % wird auf Cent abgerundet.
* **Zwölf Monate** (§ 19 Abs 1) laufen ab dem Tag der Meldung der Vollendung; ob das Ende auf einem freien Tag verschoben wird, sagt das
  Gesetz nicht. Die Funktion nimmt die Verschiebungsregel als Eingabe.
* **Kaufoption:** Für Anträge ab 2023 gilt die neue Frist; für frühere ist die Fassung offen.

## Nicht modelliert

* Die Richtlinien nach § 17 Abs 2 (angemessene Kosten, Anforderungen); sie sind Eingaben.
* § 18 Abs 1 (Förderungsform) und § 18 Abs 3 Satz 2 (Kreditübernahme des Erwerbers), § 19 Abs 1 Inhalt der Abrechnung.
* § 19 Abs 2 Satz 2 (Absehen von der Kündigung unter der Auflage, die Mieten nach den angemessenen Kosten zu rechnen).
* § 2 Abs 3 (Förderantrag, gesicherte Finanzierung) und § 43 Abs 1 (kein Baubeginn vor Annahme der Zusicherung, mit Ausnahmen): als erfüllt
  angenommen; `ja` sagt nur, dass die gerechneten Voraussetzungen nicht entgegenstehen.
* § 21 Abs 1 (Sollvorschrift für Gemeinden, ohne Rechtsfolge) und § 15b WGG (Ablauf der Übertragung).
* §§ 12 und 13 (Kündigung und Fälligstellung) stehen in `KtnWBFG/Kuendigung.lean`.
-/

-- Modultabelle: §§ 10, 16 bis 19, 21 K-WBFG 2017 (Mietwohnungen und Wohnheime) | `miete_nur_gbv_gemeinde`, `kredit_deckel`, `option_2022_2023`

namespace AustrianLawLean.KtnWBFG.Mietwohnbau

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender Ende kalender2026)

/-- Die drei Vorhaben des § 16 Abs 1. -/
inductive Vorhaben where
  /-- Z 1: Mietwohnungen im mehrgeschossigen Wohnbau und Reihenhäuser. -/
  | mietwohnungen
  /-- Z 2: Wohnheime. -/
  | wohnheim
  /-- Z 3: Wohnungen oder Wohnräume durch Auf-, Zu-, Um- oder Einbauten. -/
  | umbau
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Werber where
  /-- Gemeinnützige Bauvereinigung. -/
  | bauvereinigung
  /-- Gemeinde. -/
  | gemeinde
  /-- Gemeindeverband. -/
  | gemeindeverband
  /-- Körperschaft oder Vermögensmasse mit ausschließlich kirchlichen, gemeinnützigen oder mildtätigen Zwecken (Z 2 lit c). -/
  | gemeinnuetzigeEinrichtung
  /-- Jede andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 50 Abs 7: Geltungsbeginn für Bauvorhaben nach dem III. Abschnitt ist das Wohnbauprogramm 2018. -/
def vorGeltungsbeginn (programmJahr : Nat) : Bool := decide (programmJahr < 2018)

/-- § 16 Abs 1: Wer für welches Vorhaben gefördert werden darf. -/
def werberErlaubt : Vorhaben → Werber → Bool
  | .mietwohnungen, w => decide (w = .bauvereinigung ∨ w = .gemeinde)
  | .umbau, w => decide (w = .bauvereinigung ∨ w = .gemeinde)
  | .wohnheim, w => decide (w ≠ .sonstige)

/-- § 17 Abs 1 Z 1: höchste Nutzfläche je Wohnung in m² nach der Zahl der im Haushalt lebenden Personen. -/
def flaecheGrenzeM2 (personen : Nat) : Nat := if 5 < personen then 150 else 130

/-- § 17 Abs 1 Z 1 und der letzte Unterabsatz: passt die Fläche? Bei besonderen Wohnformen kann davon abgesehen werden (`offen`). -/
def flaechePasst (flaecheM2 personen : Nat) (besondereWohnform : Bool) : Wertung :=
  if flaecheM2 ≤ flaecheGrenzeM2 personen then .ja
  else if besondereWohnform then .offen else .nein

/-- Ein Vorhaben nach § 16 mit den Voraussetzungen des § 17 Abs 1, 3 und 4. -/
structure Antrag where
  vorhaben : Vorhaben
  werber : Werber
  /-- Größte Nutzfläche einer Wohnung in m². -/
  flaecheM2 : Nat
  /-- Zahl der im gemeinsamen Haushalt lebenden Personen dieser Wohnung. -/
  personen : Nat
  /-- § 17 Abs 1 letzter Unterabsatz: Wohngemeinschaft, Wohnverbund oder besondere Wohnform. -/
  besondereWohnform : Bool
  /-- § 17 Abs 1 Z 2: angemessene Gesamtbaukosten eingehalten (Eingabe aus den Richtlinien). -/
  kostenEingehalten : Bool
  /-- § 17 Abs 1 Z 2: förderbare Abbruch- und Entsorgungskosten eingehalten (Eingabe; `true`, wenn keine anfallen). Der Beirat kann nur eine
      Überschreitung der Gesamtbaukosten zulassen, nicht dieser Kosten. -/
  abbruchkostenEingehalten : Bool
  /-- § 17 Abs 1 letzter Satz: berücksichtigungswürdiger Fall mit Empfehlung des Wohnbauförderungsbeirates. -/
  ueberschreitungEmpfohlen : Bool
  /-- § 17 Abs 1 Z 3: im Wohnbauprogramm ausgewiesen. -/
  imWohnbauprogramm : Bool
  /-- § 17 Abs 1 Z 4: Verpflichtung zum kostendeckenden Mietzins (nur für Gemeinden, Gemeindeverbände und Einrichtungen der Z 2 lit c). -/
  mietzinsVerpflichtung : Bool
  /-- § 16 Abs 1: zur Einräumung des Miet- oder Nutzungsrechtes an begünstigte Personen (bei Z 1 auch an Unternehmen für Dienstwohnungen). -/
  fuerBeguenstigte : Bool
  /-- § 17 Abs 1 Z 5: Eigentümer der Bauliegenschaft oder Baurecht nachgewiesen. -/
  liegenschaftGesichert : Bool
  /-- § 17 Abs 1 Z 6: städtebauliche und baukünstlerische Qualität gesichert (Wertung). -/
  qualitaet : Wertung
  /-- § 17 Abs 3: Gebäude mit mehr als zwei Wohnungen oder Wohnheim. -/
  gross : Bool
  /-- § 17 Abs 3: Auflage der einheitlichen Vergabevorschriften, oder Bundesvergaberecht gilt ohnehin. -/
  vergabeGesichert : Bool
  /-- § 50 Abs 8: Vergabeverfahren schon vor dem 1. Jänner 2018 durch einen außenwirksamen Akt eingeleitet. -/
  verfahrenVorInkrafttreten : Bool
  /-- § 17 Abs 4: offene, mit Bescheid befristete Mängel der gemeinnützigen Bauvereinigung. -/
  offeneMaengel : Bool
  deriving Repr

/-- § 17 Abs 1 Z 4: die Mietzinsverpflichtung ist für Gemeinden, Gemeindeverbände und Einrichtungen der Z 2 lit c nötig. -/
def mietzinsNoetig (w : Werber) : Bool :=
  decide (w = .gemeinde ∨ w = .gemeindeverband ∨ w = .gemeinnuetzigeEinrichtung)

/-- Die feststehenden Voraussetzungen der §§ 16 Abs 1 und 17 (ohne Fläche und Qualität). -/
def tatsachenErfuellt (a : Antrag) : Bool :=
  werberErlaubt a.vorhaben a.werber
  && (a.kostenEingehalten || a.ueberschreitungEmpfohlen)
  && a.abbruchkostenEingehalten
  && a.imWohnbauprogramm
  && a.fuerBeguenstigte
  && (!mietzinsNoetig a.werber || a.mietzinsVerpflichtung)
  && a.liegenschaftGesichert
  && (!(a.gross || decide (a.vorhaben = .wohnheim)) || a.vergabeGesichert || a.verfahrenVorInkrafttreten)
  && (!(decide (a.werber = .bauvereinigung)) || !a.offeneMaengel)

/-- §§ 16, 17: darf gefördert werden? `none`: Wohnbauprogramm vor 2018 (§ 50 Abs 7). Feststehende Mängel gehen vor offenen Wertungen. `ja`
    heißt nur, dass die gerechneten Voraussetzungen nicht entgegenstehen. -/
def foerderfaehig (programmJahr : Nat) (a : Antrag) : Option Wertung :=
  if vorGeltungsbeginn programmJahr then none
  else some (Wertung.und (Wertung.ofBool (tatsachenErfuellt a))
    (Wertung.und (flaechePasst a.flaecheM2 a.personen a.besondereWohnform) a.qualitaet))

/-- Wozu die Geschäftsräume dienen (§ 16 Abs 2). -/
inductive Geschaeftszweck where
  /-- Ärztliche Betreuung. -/
  | aerztlich
  /-- Gegenstände des täglichen Bedarfs oder Dienstleistungen des täglichen Lebens. -/
  | taeglicherBedarf
  /-- Jeder andere Zweck. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Geschäftsräume in geförderten Gebäuden können nur für die genannten Zwecke mitgefördert werden, und wenn sie dafür erforderlich
    sind (Wertung). -/
def geschaeftsraeumeFoerderbar (zweck : Geschaeftszweck) (erforderlich : Wertung) : Wertung :=
  if zweck = .sonstiger then .nein else erforderlich

/-- § 18 Abs 2: höchster Förderungskredit in Cent aus den nachgewiesenen und den angemessenen Gesamtbaukosten. -/
def hoechstKreditCent (tatsaechlich angemessen : Nat) : Nat := min tatsaechlich angemessen * 4 / 5

/-- § 18 Abs 3 Satz 1: Folge der Übertragung in das Wohnungseigentum natürlicher Personen für Annuitätenzuschüsse.
    `einstellen` sagt, ob sie eingestellt werden, `rueckzahlen`, ob eine gemeinnützige Bauvereinigung den Anteil mit Zinsen zurückzahlen muss. -/
structure Uebertragungsfolge where
  einstellen : Bool
  rueckzahlen : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 3 Satz 1. -/
def uebertragung (anNatuerlichePerson bauvereinigung zuschussGewaehrt : Bool) : Uebertragungsfolge :=
  { einstellen := anNatuerlichePerson && zuschussGewaehrt,
    rueckzahlen := anNatuerlichePerson && zuschussGewaehrt && bauvereinigung }

/-- § 19 Abs 1: letzter Tag der Vorlage der Endabrechnung (zwölf Monate nach der Meldung der Vollendung) nach der Regel `r`. `programmJahr` ist
    das Jahr des Wohnbauprogramms, das das Vorhaben ausweist; `none` vor 2018 (§ 50 Abs 7, altes Recht). -/
def endabrechnungBis (programmJahr : Nat) (r : Regel) (k : Fristkalender) (meldung : Datum) : Option Ende :=
  if vorGeltungsbeginn programmJahr then none else some (r.ende k (Datum.plusMonate meldung 12).toTag)

/-- § 19 Abs 1 und 2 Satz 1: Kann der Kredit gekündigt werden? `verlaengert` ist eine schriftlich genehmigte Verlängerung bis zu diesem Tag,
    `ohneVerzug` die Wertung, ob ohne Verzug vorgelegt wurde, `vollstaendig`, ob die Abrechnung den verlangten Inhalt hat. Kündbar ist er, wenn
    eine der Pflichten des Abs 1 verletzt ist. `none`: Wohnbauprogramm vor 2018 (§ 50 Abs 7). -/
def kuendbarWegenEndabrechnung (programmJahr : Nat) (r : Regel) (k : Fristkalender) (meldung vorgelegt : Datum) (verlaengert : Option Datum)
    (ohneVerzug : Wertung) (vollstaendig : Bool) : Option Wertung :=
  let ende := match verlaengert with
    | some bis => if vorGeltungsbeginn programmJahr then none else some (r.ende k bis.toTag)
    | none => endabrechnungBis programmJahr r k meldung
  ende.map fun e =>
    (Wertung.und (e.rechtzeitig vorgelegt.toTag) (Wertung.und ohneVerzug (Wertung.ofBool vollstaendig))).nicht

/-- § 21 Abs 2 Satz 1: reichen die Eigenmittel der gemeinnützigen Bauvereinigung (mindestens 5 % der Herstellungskosten)? -/
def eigenmittelReichen (eigenCent herstellungCent : Nat) : Bool := decide (herstellungCent ≤ 20 * eigenCent)

/-- Ergebnis zur Kaufoption des § 21 Abs 2 Satz 2. -/
inductive Option21 where
  /-- § 50 Abs 7: Das Vorhaben steht in einem Wohnbauprogramm vor 2018; es gilt das alte Recht, dazu sagt das Modell nichts. -/
  | altesRecht
  /-- Der Eigenmittelanteil wurde aufgebracht: keine Option. -/
  | keine
  /-- Option nach so vielen Jahren Miet- oder Nutzungsdauer. -/
  | nachJahren (jahre : Nat)
  /-- Fünf oder zehn Jahre; das Gesetz sagt nicht, welche Fassung gilt. -/
  | fuenfOderZehn
  deriving DecidableEq, Repr

/-- § 21 Abs 2 Satz 2: die Kaufoption. `programmJahr` ist das Jahr des Wohnbauprogramms, das das Bauvorhaben ausweist (§ 50 Abs 7), `antrag` der
    Tag des Förderungsantrags. Vor 2023 ist zwischen alter und neuer Frist nicht entschieden (keine Übergangsbestimmung). -/
def kaufoption (programmJahr : Nat) (antrag : Datum) (eigenCent herstellungCent : Nat) : Option21 :=
  if vorGeltungsbeginn programmJahr then .altesRecht
  else if eigenmittelReichen eigenCent herstellungCent then .keine
  else if Datum.lt antrag ⟨2023, 1, 1⟩ then .fuenfOderZehn else .nachJahren 5

/-- § 10 Abs 1: rückzahlbare Annuitätenzuschüsse auf die Dauer von höchstens 20 Jahren (hier in Monaten, 240). -/
def annuitaetenDauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 240)

/-! ## Beispiele -/

/-- Eine gemeinnützige Bauvereinigung baut Mietwohnungen, alles erfüllt. -/
def beispielAntrag : Antrag :=
  { vorhaben := .mietwohnungen, werber := .bauvereinigung, flaecheM2 := 130, personen := 4, besondereWohnform := false,
    kostenEingehalten := true, abbruchkostenEingehalten := true, ueberschreitungEmpfohlen := false, imWohnbauprogramm := true, mietzinsVerpflichtung := false,
    fuerBeguenstigte := true,
    liegenschaftGesichert := true, qualitaet := .ja, gross := true, vergabeGesichert := true, verfahrenVorInkrafttreten := false, offeneMaengel := false }

example : foerderfaehig 2026 beispielAntrag = some .ja := by decide
example : foerderfaehig 2026 { beispielAntrag with flaecheM2 := 131 } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with flaecheM2 := 150, personen := 6 } = some .ja := by decide
example : foerderfaehig 2026 { beispielAntrag with flaecheM2 := 151, personen := 6, besondereWohnform := true } = some .offen := by decide
example : foerderfaehig 2026 { beispielAntrag with offeneMaengel := true } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with werber := .gemeinde, offeneMaengel := true } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with werber := .gemeinde, offeneMaengel := true, mietzinsVerpflichtung := true } = some .ja := by decide
example : foerderfaehig 2026 { beispielAntrag with werber := .gemeindeverband, mietzinsVerpflichtung := true } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with vorhaben := .wohnheim, werber := .gemeindeverband, mietzinsVerpflichtung := true } = some .ja := by
  decide
example : foerderfaehig 2026 { beispielAntrag with vergabeGesichert := false } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with vergabeGesichert := false, gross := false } = some .ja := by decide
example : foerderfaehig 2026 { beispielAntrag with vorhaben := .wohnheim, vergabeGesichert := false, gross := false } = some .nein := by decide
example : foerderfaehig 2018 { beispielAntrag with vergabeGesichert := false, verfahrenVorInkrafttreten := true } = some .ja := by decide
example : foerderfaehig 2026 { beispielAntrag with abbruchkostenEingehalten := false, ueberschreitungEmpfohlen := true } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with kostenEingehalten := false } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with kostenEingehalten := false, ueberschreitungEmpfohlen := true } = some .ja := by decide
example : foerderfaehig 2026 { beispielAntrag with imWohnbauprogramm := false } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with liegenschaftGesichert := false } = some .nein := by decide
example : foerderfaehig 2026 { beispielAntrag with qualitaet := .offen } = some .offen := by decide
example : foerderfaehig 2026 { beispielAntrag with fuerBeguenstigte := false } = some .nein := by decide
example : geschaeftsraeumeFoerderbar .aerztlich .ja = .ja ∧ geschaeftsraeumeFoerderbar .taeglicherBedarf .offen = .offen ∧
    geschaeftsraeumeFoerderbar .sonstiger .ja = .nein := by decide
example : foerderfaehig 2017 beispielAntrag = none := by decide
example : hoechstKreditCent 100000000 90000000 = 72000000 := by decide
example : hoechstKreditCent 80000000 90000000 = 64000000 := by decide
example : uebertragung true true true = ⟨true, true⟩ := by decide
example : uebertragung true false true = ⟨true, false⟩ := by decide
example : uebertragung false true true = ⟨false, false⟩ := by decide
example : annuitaetenDauerZulaessig 240 = true ∧ annuitaetenDauerZulaessig 241 = false := by decide
example : eigenmittelReichen 500000 10000000 = true ∧ eigenmittelReichen 499999 10000000 = false := by decide
example : kaufoption 2017 ⟨2019, 1, 1⟩ 0 10000000 = .altesRecht := by decide
example : kaufoption 2018 ⟨2017, 12, 31⟩ 0 10000000 = .fuenfOderZehn := by decide
example : kaufoption 2023 ⟨2023, 1, 1⟩ 500000 10000000 = .keine := by decide

/-- § 19 Abs 1: Meldung der Vollendung am 2. März 2026, Vorlage am 2. März 2027 rechtzeitig, einen Tag später nicht (Dienstag, kein
    Feiertag). -/
example : kuendbarWegenEndabrechnung 2026 .art5 kalender2026 ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ none .ja true = some .nein ∧
    kuendbarWegenEndabrechnung 2026 .art5 kalender2026 ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ none .ja true = some .ja ∧
    kuendbarWegenEndabrechnung 2026 .art5 kalender2026 ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ none .offen true = some .offen ∧
    kuendbarWegenEndabrechnung 2026 .art5 kalender2026 ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ none .ja false = some .ja := by decide +kernel

/-- Eine genehmigte Verlängerung bis 1. Juni 2027 macht die Vorlage am 3. März 2027 rechtzeitig. -/
example : kuendbarWegenEndabrechnung 2026 .art5 kalender2026 ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ (some ⟨2027, 6, 1⟩) .ja true = some .nein := by
  decide +kernel

/-- Vorhaben im Wohnbauprogramm 2016: keine Antwort, auch bei Meldung nach 2018. -/
example : kuendbarWegenEndabrechnung 2016 .art5 kalender2026 ⟨2019, 3, 4⟩ ⟨2021, 3, 4⟩ none .ja true = none ∧
    endabrechnungBis 2016 .art5 kalender2026 ⟨2019, 3, 4⟩ = none := by decide +kernel

/-! ## Sätze -/

/-- § 16 Abs 1 Z 1: Für Mietwohnungen und Reihenhäuser werden nur gemeinnützige Bauvereinigungen und Gemeinden gefördert; ein
    Gemeindeverband nur für Wohnheime. -/
theorem miete_nur_gbv_gemeinde (w : Werber) :
    (werberErlaubt .mietwohnungen w = true ↔ w = .bauvereinigung ∨ w = .gemeinde) ∧
    werberErlaubt .mietwohnungen .gemeindeverband = false ∧ werberErlaubt .wohnheim .gemeindeverband = true := by
  refine ⟨by simp [werberErlaubt], by decide, by decide⟩

/-- § 18 Abs 2: Der Kredit übersteigt nie 80 % der nachgewiesenen und nie 80 % der angemessenen Kosten. -/
theorem kredit_deckel (t a : Nat) : 5 * hoechstKreditCent t a ≤ 4 * t ∧ 5 * hoechstKreditCent t a ≤ 4 * a := by
  unfold hoechstKreditCent
  omega

example : 5 * hoechstKreditCent 100000000 90000000 ≤ 4 * 90000000 := (kredit_deckel 100000000 90000000).2

/-- § 17 Abs 1 Z 1: Ohne besondere Wohnform scheitert jede Fläche über der Grenze, gleich wie die Qualität bewertet wird. -/
theorem flaeche_ueber_grenze_versagt (j : Nat) (hj : 2018 ≤ j) (a : Antrag) (h : flaecheGrenzeM2 a.personen < a.flaecheM2) (hw : a.besondereWohnform = false) :
    foerderfaehig j a = some .nein := by
  have hg : vorGeltungsbeginn j = false := by simp [vorGeltungsbeginn]; omega
  have h' : ¬ a.flaecheM2 ≤ flaecheGrenzeM2 a.personen := by omega
  simp only [foerderfaehig, flaechePasst, hg, h', hw, Bool.false_eq_true, ite_false]
  cases a.qualitaet <;> cases tatsachenErfuellt a <;> rfl

example : foerderfaehig 2026 { beispielAntrag with flaecheM2 := 131 } = some .nein :=
  flaeche_ueber_grenze_versagt 2026 (by decide) _ (by decide) rfl

/-- § 21 Abs 2: derselbe Fall mit Antrag am 31. Dezember 2022 (fünf oder zehn Jahre) und am 1. Jänner 2023 (fünf Jahre). -/
theorem option_2022_2023 :
    kaufoption 2022 ⟨2022, 12, 31⟩ 0 10000000 = .fuenfOderZehn ∧ kaufoption 2022 ⟨2023, 1, 1⟩ 0 10000000 = .nachJahren 5 := by decide

end AustrianLawLean.KtnWBFG.Mietwohnbau
