import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Werke im Unterricht und in Schulbüchern: Lernplattform, Film in der Schule, Liederbuch (§§ 42g, 45, 51, 56c, 59c UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 42g (`NOR40241394`), § 45 (`NOR40041623`),
§ 51 (`NOR40041626`), § 56c (`NOR40041631`), § 59c (`NOR40173324`).

Das Kopieren für die Klasse (§ 42 Abs 6) rechnet `UrhG/Nutzung.lean`.

* **Digital (§ 42g):** Bildungseinrichtungen dürfen veröffentlichte Werke zur Veranschaulichung nutzen, in ihren Räumen oder in einer gesicherten Plattform, soweit nicht kommerziell. Schulbücher und junge Filme nur in Auszügen, in der Regel bis 10 %.
* **Vergütung:** Fast immer schuldet die Schule dafür eine Vergütung, die eine Verwertungsgesellschaft einzieht. Erlaubnis und Vergütung sind zwei Fragen.
* **Liederbuch und Schulbuch (§§ 45, 51, 59c):** nicht kommerziell, mit Rechten von der Verwertungsgesellschaft auch kommerziell.
* **Prüfungsaufgaben (§ 59c Abs 2):** Die Bestimmung trägt nur mit erworbenen Rechten.
* **Film zeigen (§ 56c):** Schulen und Universitäten, nicht aber eigens für den Unterricht gemachte Filme.
* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. In dieser Fassung gelten §§ 45, 51 und 56c seit 1. Juli 2003, § 59c seit 1. Oktober 2015 und § 42g seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft; bei § 42g ist eine Nutzung vor 2022 `offen`.

## Rechtsprechung

Gelesen als Rechtssätze (RIS Justiz, am 29. Dezember 2026), nicht im Volltext.

* RS0124185: Die Filmvorführung in einzelnen Klassen von Pflichtschulen ist »eine öffentliche Wiedergabe im Unterricht im Sinn des § 56c Abs 1 und 2 UrhG« und löst die Vergütung aus. Die Schule braucht also § 56c, auch wenn nur die eigene Klasse zusieht.

## Zweifel

* **§ 59c Abs 2 (Lesart):** Abs 1 gilt „sinngemäß“ und erlaubt die Nutzung mit erworbenen Rechten „auch“ zu kommerziellen Zwecken. Eine freie nicht kommerzielle Nutzung enthält § 59c nicht; bei §§ 45, 51 und 54 kommt sie aus der Grundnorm. Ob nicht kommerzielle Prüfungsaufgaben anders gedeckt sind (etwa nach § 42 Abs 6 für die Kopien der Klasse), rechnet das Modul nicht.
* **„In der Regel bis zu zehn Prozent“:** Darüber hinaus gibt es Ausnahmen. Das Modell fragt dafür nach der Wertung `ausnahmsweiseGeringfuegig`. Das ganze Werk ist nie ein Auszug.

## Nicht modelliert

* @nicht-modelliert 10001848/p59c/abs1/satz2: Die erteilte Bewilligung wirkt auch für Urheber ohne Wahrnehmungsvertrag; Rechtsfolge ohne eigene Voraussetzung.

* @nicht-modelliert 10001848/p42g/abs3: Kollisionsregel (Ort der Nutzung ist der Sitzstaat der Einrichtung), ohne Rechtsfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42g, 45, 51, 56c, 59c UrhG: digitaler Unterricht, Schulbuch, Liederbuch, Film in der Schule, Prüfungsaufgaben | `lernplattform_beispiele`, `schulfilm_beispiele`

namespace AustrianLawLean.UrhG.Unterricht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UrhG (allesErfuellt verguetungGeschuldet)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Merkmale eines Werkes für die Umfangsgrenzen (§ 42g Abs 2). Mehrere können zugleich vorliegen. -/
structure Werkart where
  /-- Satz 1: nach Beschaffenheit und Bezeichnung zum Schul- oder Unterrichtsgebrauch bestimmt, etwa ein Schulbuch. -/
  istSchulwerk : Bool
  /-- Satz 1: Werk der Filmkunst, dessen Erstaufführung vor höchstens zwei Jahren war. -/
  istNeuerFilm : Bool
  /-- Satz 2: Bild, Darstellung nach § 2 Z 3, Werk geringen Umfangs oder vergriffenes Werk. -/
  istVollstaendigNutzbar : Bool
  deriving DecidableEq, Repr

/-- Ein Schulbuch ohne Merkmal des Satzes 2. -/
def Werkart.schulwerk : Werkart := ⟨true, false, false⟩

/-- Ein junger Film ohne Merkmal des Satzes 2. -/
def Werkart.neuerFilm : Werkart := ⟨false, true, false⟩

/-- Ein Werk allein nach Satz 2. -/
def Werkart.vollstaendigNutzbar : Werkart := ⟨false, false, true⟩

/-- Jedes andere Werk. -/
def Werkart.sonstiges : Werkart := ⟨false, false, false⟩

/-- § 42g Abs 2: Hält die Nutzung die Grenzen zum Umfang ein? `prozent`: genutzter Anteil am Werk. `ausnahmsweiseGeringfuegig`: über 10 % noch geringfügig. `bewilligungErlangbar`: eine Bewilligung zu angemessenen Bedingungen ist zu bekommen.
    Fällt ein Werk unter Satz 1 und Satz 2 zugleich (vergriffenes Schulbuch), sagt der Text nicht, welche Regel vorgeht: Erlauben nicht beide Sätze die Nutzung, ist sie `offen`.
    Für Werke ohne Merkmal stellt Abs 2 keine Grenze auf.
    * @key 10001848/p42g/abs2/satz1
    * @key 10001848/p42g/abs2/satz2
    * @key 10001848/p42g/abs2/satz3 -/
def umfangEingehalten (art : Werkart) (prozent : Nat) (ausnahmsweiseGeringfuegig bewilligungErlangbar : Wertung) : Wertung :=
  if 100 < prozent then offen else
  let auszug := if prozent ≤ 10 then ja else if prozent == 100 then nein else ausnahmsweiseGeringfuegig
  let satz1 := art.istSchulwerk || art.istNeuerFilm
  if !satz1 && !art.istVollstaendigNutzbar then ja else
  und bewilligungErlangbar.nicht
    (if satz1 && art.istVollstaendigNutzbar then (if auszug == ja then ja else offen)
     else if satz1 then auszug else ja)

/-- § 42g Abs 2 Satz 4: Wer die Nutzung ausschließen will, muss Bedingungen ins Internet stellen und rasch auf Anfragen reagieren können. Fehlt eines, ist der Ausschluss nicht wirksam (`nein`); sonst sagt der Satz nur, dass diese Pflichten erfüllt sind (`offen`).
    * @key 10001848/p42g/abs2/satz4 -/
def ausschlussErklaert (bedingungenImInternet raschReagiert : Wertung) : Wertung :=
  match und bedingungenImInternet raschReagiert with
  | .nein => nein
  | _ => offen

/-- Eine digitale Nutzung im Unterricht (§ 42g Abs 1). -/
structure Digital where
  bildungseinrichtung : Wertung
  zurVeranschaulichung : Wertung
  veroeffentlicht : Wertung
  /-- Unter Verantwortung der Einrichtung in ihren Räumen oder anderswo (Z 1) oder in einer gesicherten elektronischen Umgebung (Z 2). -/
  inRaeumenOderGesicherterUmgebung : Wertung
  /-- Zugang haben nur Schüler, Studierende und Lehrpersonal der Einrichtung. -/
  nurEigenerKreis : Wertung
  nichtKommerziellGerechtfertigt : Wertung
  umfang : Wertung
  deriving DecidableEq, Repr

/-- Darf die Einrichtung das Werk digital nutzen (§ 42g Abs 1 und 2)? `nein` heißt: § 42g trägt es nicht.
    * @key 10001848/p42g/abs1/satz1
    * @key 10001848/p42g/abs1/z1
    * @key 10001848/p42g/abs1/z2
    * @key 10001848/p42g/abs1/s1 -/
def digitaleUnterrichtsnutzungGreift (tag : Datum) (d : Digital) : Wertung :=
  if tag.lt ⟨2022, 1, 1⟩ then offen else
  allesErfuellt [d.bildungseinrichtung, d.zurVeranschaulichung, d.veroeffentlicht, d.inRaeumenOderGesicherterUmgebung, d.nurEigenerKreis, d.nichtKommerziellGerechtfertigt, d.umfang]

/-- § 42g Abs 5: Wirkt eine Vertragsklausel, die die Nutzung nach Abs 1 ausschließt? Nein.
    * @key 10001848/p42g/abs5 -/
def klauselGegenUnterrichtsnutzungWirkt (betrifftNutzungNachAbs1 : Bool) : Wertung := if betrifftNutzungNachAbs1 then nein else offen

/-- Die Lernplattform der Schule, für die eigene Klasse, mit zehn Prozent aus dem Schulbuch. -/
def lernplattform : Digital :=
  { bildungseinrichtung := ja, zurVeranschaulichung := ja, veroeffentlicht := ja, inRaeumenOderGesicherterUmgebung := ja,
    nurEigenerKreis := ja, nichtKommerziellGerechtfertigt := ja, umfang := ja }

/-- **Lernplattform:** Zehn Prozent aus dem Schulbuch gehen, elf Prozent nur ausnahmsweise, das ganze Buch nie. Gibt es eine Lizenz zu angemessenen Bedingungen, geht auch der Auszug nicht. Offene Internetseiten sind nicht erfasst. Vor 2022 ist es `offen`. -/
theorem lernplattform_beispiele :
    digitaleUnterrichtsnutzungGreift ⟨2026, 5, 4⟩ lernplattform = ja ∧ digitaleUnterrichtsnutzungGreift ⟨2022, 1, 1⟩ lernplattform = ja ∧ digitaleUnterrichtsnutzungGreift ⟨2021, 12, 31⟩ lernplattform = offen ∧
    umfangEingehalten .schulwerk 10 nein nein = ja ∧ umfangEingehalten .schulwerk 11 nein nein = nein ∧ umfangEingehalten .schulwerk 11 ja nein = ja ∧ umfangEingehalten .schulwerk 100 ja nein = nein ∧ umfangEingehalten .schulwerk 101 ja nein = offen ∧
    umfangEingehalten .schulwerk 10 nein ja = nein ∧ umfangEingehalten .neuerFilm 5 nein nein = ja ∧ umfangEingehalten .neuerFilm 50 nein nein = nein ∧
    umfangEingehalten { Werkart.schulwerk with istVollstaendigNutzbar := true } 10 nein nein = ja ∧
    umfangEingehalten { Werkart.schulwerk with istVollstaendigNutzbar := true } 11 nein nein = offen ∧
    umfangEingehalten { Werkart.schulwerk with istVollstaendigNutzbar := true } 100 nein nein = offen ∧
    umfangEingehalten { Werkart.schulwerk with istVollstaendigNutzbar := true } 11 ja nein = ja ∧
    umfangEingehalten { Werkart.schulwerk with istVollstaendigNutzbar := true } 100 nein ja = nein ∧
    umfangEingehalten { Werkart.neuerFilm with istVollstaendigNutzbar := true } 100 nein nein = offen ∧
    umfangEingehalten .vollstaendigNutzbar 100 nein nein = ja ∧ umfangEingehalten .vollstaendigNutzbar 100 nein ja = nein ∧ umfangEingehalten .vollstaendigNutzbar 100 nein offen = offen ∧ umfangEingehalten .sonstiges 100 nein ja = ja ∧
    digitaleUnterrichtsnutzungGreift ⟨2026, 5, 4⟩ { lernplattform with nurEigenerKreis := nein } = nein ∧ digitaleUnterrichtsnutzungGreift ⟨2026, 5, 4⟩ { lernplattform with bildungseinrichtung := nein } = nein ∧
    ausschlussErklaert ja ja = offen ∧ ausschlussErklaert ja nein = nein ∧ ausschlussErklaert nein ja = nein ∧ ausschlussErklaert offen ja = offen ∧
    klauselGegenUnterrichtsnutzungWirkt true = nein ∧ klauselGegenUnterrichtsnutzungWirkt false = offen := by decide

/-- **Vergütung im digitalen Unterricht:** Trägt § 42g die Nutzung, ist eine Vergütung geschuldet. Verlangen kann sie nur eine Verwertungsgesellschaft.
    * @key 10001848/p42g/abs4/satz1
    * @key 10001848/p42g/abs4/satz2 -/
theorem verguetung_digitaler_unterricht :
    verguetungGeschuldet (digitaleUnterrichtsnutzungGreift ⟨2026, 5, 4⟩ lernplattform) = ja ∧
    verguetungGeschuldet (digitaleUnterrichtsnutzungGreift ⟨2026, 5, 4⟩ { lernplattform with nurEigenerKreis := nein }) = offen ∧
    nurUeberVerwertungsgesellschaft ja false = nein := by decide

/-- **Schulbuch: Klassenkopie nicht gedeckt, Lernplattform schon.** Für Klassenkopien aus dem Schulbuch gilt die Ausnahme des § 42 Abs 6 nicht (`Nutzung.pruefeSchulgebrauch`). § 42g trägt bis zu zehn Prozent digital, für den eigenen Kreis und nicht kommerziell, ohne erlangbare Lizenz, gegen Vergütung. -/
theorem schulbuch_analog_nein_digital_ja :
    Nutzung.pruefeSchulgebrauch { Nutzung.klassensatz with fuerSchulgebrauchBestimmt := true } = .schulgebrauchswerkAusgenommen ∧
    digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with umfang := umfangEingehalten .schulwerk 10 nein nein } = ja ∧
    verguetungGeschuldet (digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with umfang := umfangEingehalten .schulwerk 10 nein nein }) = ja ∧
    digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with nurEigenerKreis := nein } = nein ∧ digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with nichtKommerziellGerechtfertigt := nein } = nein ∧
    digitaleUnterrichtsnutzungGreift ⟨2026, 9, 7⟩ { lernplattform with umfang := umfangEingehalten .schulwerk 10 nein ja } = nein := by decide

/-! ## Schulbuch und Sammlung (§§ 45, 51, 59c) -/

/-- Ob die Nutzung nicht kommerziell ist oder die Rechte von der Verwertungsgesellschaft erworben wurden (§ 59c Abs 1).
    * @key 10001848/p59c/abs1/satz1 -/
def kommerzGedeckt (nichtKommerziell rechteErworben : Wertung) : Wertung := oder nichtKommerziell rechteErworben

/-- Wohin das Werk kommt. -/
inductive Buch where
  /-- Sammlung mit Werken mehrerer Urheber für Kirchen-, Schul- oder Unterrichtsgebrauch (§ 45 Abs 1 Z 1). -/
  | sammlung
  /-- Werk, das nach Beschaffenheit und Bezeichnung für die Schule bestimmt ist (§ 45 Abs 1 Z 2). -/
  | schulwerk
  /-- Anderes Werk. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 45 Abs 1: Sprachwerke und Darstellungen nach § 2 Z 3, nach ihrem Erscheinen. `darstellung`: Werk nach § 2 Z 3. Darstellungen und alles in einem Schulwerk nur zur Erläuterung des Inhalts. `gedeckt` aus `kommerzGedeckt`.
    * @key 10001848/p45/abs1/satz1
    * @key 10001848/p45/abs1/z1
    * @key 10001848/p45/abs1/z2 -/
def schulbuchAufnahmeGreift (ziel : Buch) (darstellung : Bool) (nurZurErlaeuterung einzelnesErschienenesWerk umfangGerechtfertigt gedeckt : Wertung) : Wertung :=
  allesErfuellt [ofBool (ziel != .anderes), einzelnesErschienenesWerk, umfangGerechtfertigt, gedeckt,
    if ziel == .schulwerk || darstellung then nurZurErlaeuterung else ja]

/-- § 45 Abs 2: Sprachwerke nach ihrem Erscheinen in Schulfunksendungen, die die Unterrichtsbehörde für zulässig erklärt hat.
    * @key 10001848/p45/abs2 -/
def schulfunkGreift (erschienen umfangGerechtfertigt vonBehoerdeZugelassen alsSchulfunkBezeichnet gedeckt : Wertung) : Wertung :=
  allesErfuellt [erschienen, umfangGerechtfertigt, vonBehoerdeZugelassen, alsSchulfunkBezeichnet, gedeckt]

/-- § 51 Abs 1: Einzelne erschienene Lieder und Musikstücke als Noten in einem Schulwerk. `gesangssammlung`: für den Gesangsunterricht bestimmte Sammlung mit mehreren Urhebern (Z 1), sonst nur zur Erläuterung (Z 2). `gedeckt` aus `kommerzGedeckt`.
    * @key 10001848/p51/abs1/satz1
    * @key 10001848/p51/abs1/z1
    * @key 10001848/p51/abs1/z2 -/
def notenImSchulwerkGreift (einzelnesErschienenesWerk schulwerk umfangGerechtfertigt gesangssammlung nurZurErlaeuterung gedeckt : Wertung) : Wertung :=
  allesErfuellt [einzelnesErschienenesWerk, schulwerk, umfangGerechtfertigt, gedeckt, oder gesangssammlung nurZurErlaeuterung]

/-- § 59c Abs 2: Werke in Prüfungsaufgaben, die sich mit dem Werk auseinandersetzen, in Schulen, Universitäten und anderen Bildungseinrichtungen. § 59c trägt das nur mit den bei der Verwertungsgesellschaft erworbenen Rechten (Abs 1 sinngemäß).
    § 42 Abs 6 bleibt unberührt, die Kopien für die Klasse rechnet `UrhG.Nutzung.pruefeSchulgebrauch`.
    * @key 10001848/p59c/abs2/satz1
    * @key 10001848/p59c/abs2/satz2 -/
def pruefungsaufgabeGreift (erschienen umfangGerechtfertigt auseinandersetzungMitDemWerk bildungseinrichtung rechteErworben : Wertung) : Wertung :=
  allesErfuellt [erschienen, umfangGerechtfertigt, auseinandersetzungMitDemWerk, bildungseinrichtung, rechteErworben]

/-- **Schulbuch, Liederbuch, Schularbeit:** Ein Gedicht in einer Lesebuch-Sammlung geht, eine Karte im Sachbuch nur zur Erläuterung. Der Verlag, der Geld verdient, braucht die Rechte der Verwertungsgesellschaft. -/
theorem schulbuch_beispiele :
    schulbuchAufnahmeGreift .sammlung false nein ja ja (kommerzGedeckt ja nein) = ja ∧ schulbuchAufnahmeGreift .sammlung true nein ja ja ja = nein ∧ schulbuchAufnahmeGreift .schulwerk false nein ja ja ja = nein ∧
    schulbuchAufnahmeGreift .schulwerk false ja ja ja ja = ja ∧ schulbuchAufnahmeGreift .anderes false ja ja ja ja = nein ∧ schulbuchAufnahmeGreift .sammlung false ja ja ja (kommerzGedeckt nein nein) = nein ∧
    schulbuchAufnahmeGreift .sammlung false ja ja ja (kommerzGedeckt nein ja) = ja ∧ schulbuchAufnahmeGreift .sammlung false ja nein ja ja = nein ∧
    schulfunkGreift ja ja ja ja ja = ja ∧ schulfunkGreift ja ja nein ja ja = nein ∧ schulfunkGreift ja ja ja nein ja = nein ∧
    notenImSchulwerkGreift ja ja ja ja nein ja = ja ∧ notenImSchulwerkGreift ja ja ja nein ja ja = ja ∧ notenImSchulwerkGreift ja ja ja nein nein ja = nein ∧ notenImSchulwerkGreift ja nein ja ja ja ja = nein ∧
    pruefungsaufgabeGreift ja ja ja ja ja = ja ∧ pruefungsaufgabeGreift ja ja ja ja nein = nein ∧ pruefungsaufgabeGreift ja ja nein ja ja = nein ∧ pruefungsaufgabeGreift ja ja ja nein ja = nein := by decide

/-- **Vergütung im Schulbuch:** Für Aufnahmen und Schulfunk nach § 45 Abs 1 und 2 und für Noten nach § 51 Abs 1 schuldet der Nutzer eine Vergütung, die nur eine Verwertungsgesellschaft verlangt.
    * @key 10001848/p45/abs3/satz1
    * @key 10001848/p45/abs3/satz2
    * @key 10001848/p51/abs2/satz1
    * @key 10001848/p51/abs2/satz2 -/
theorem verguetung_schulbuch_und_noten :
    verguetungGeschuldet (schulbuchAufnahmeGreift .sammlung false ja ja ja ja) = ja ∧ verguetungGeschuldet (notenImSchulwerkGreift ja ja ja ja nein ja) = ja ∧
    verguetungGeschuldet (schulfunkGreift ja ja nein ja ja) = offen ∧ nurUeberVerwertungsgesellschaft ja false = nein := by decide

/-- **Jede Voraussetzung zählt:** Fehlt eine, trägt § 42g nicht; bei Schulfunk, Noten und Prüfungsaufgaben ebenso. -/
theorem jede_voraussetzung_zaehlt_unterricht :
    [{ lernplattform with bildungseinrichtung := nein }, { lernplattform with zurVeranschaulichung := nein }, { lernplattform with veroeffentlicht := nein },
      { lernplattform with inRaeumenOderGesicherterUmgebung := nein }, { lernplattform with nurEigenerKreis := nein }, { lernplattform with nichtKommerziellGerechtfertigt := nein },
      { lernplattform with umfang := nein }].all (fun d => digitaleUnterrichtsnutzungGreift ⟨2026, 5, 4⟩ d == nein) = true ∧
    schulfunkGreift nein ja ja ja ja = nein ∧ schulfunkGreift ja nein ja ja ja = nein ∧ schulfunkGreift ja ja ja ja nein = nein ∧ notenImSchulwerkGreift nein ja ja ja ja ja = nein ∧ notenImSchulwerkGreift ja ja nein ja ja ja = nein ∧ notenImSchulwerkGreift ja ja ja ja ja nein = nein ∧
    pruefungsaufgabeGreift nein ja ja ja ja = nein ∧ pruefungsaufgabeGreift ja nein ja ja ja = nein ∧ pruefungsaufgabeGreift ja ja ja ja nein = nein := by decide

/-! ## Filme im Unterricht (§ 56c) -/

/-- § 56c Abs 1 und 3: Darf die Schule oder Universität den Film samt Musik öffentlich aufführen? Nicht für Filme, die selbst für den Unterricht bestimmt sind, und nicht mit rechtswidrig hergestellten oder verbreiteten Trägern.
    * @key 10001848/p56c/abs1
    * @key 10001848/p56c/abs3/satz1
    * @key 10001848/p56c/abs3/z1
    * @key 10001848/p56c/abs3/z2 -/
def schulfilmGreift (schuleOderUniversitaet zweckUnterricht umfangGerechtfertigt : Wertung) (unterrichtsfilm rechtswidrigerTraeger : Bool) : Wertung :=
  allesErfuellt [schuleOderUniversitaet, zweckUnterricht, umfangGerechtfertigt, ofBool (!unterrichtsfilm), ofBool (!rechtswidrigerTraeger)]

/-- **Film in der Klasse:** Ein Spielfilm zum Unterricht geht gegen Vergütung, ein Lehrfilm und eine Raubkopie nicht. Eine Volkshochschule, die keine Schule ist, hat § 56c nicht. -/
theorem schulfilm_beispiele :
    schulfilmGreift ja ja ja false false = ja ∧ schulfilmGreift ja ja ja true false = nein ∧ schulfilmGreift ja ja ja false true = nein ∧ schulfilmGreift nein ja ja false false = nein ∧ schulfilmGreift ja nein ja false false = nein ∧
    schulfilmGreift ja ja nein false false = nein := by decide

/-- **Vergütung für den Schulfilm:** Führt die Schule den Film nach § 56c Abs 1 auf, schuldet sie eine Vergütung.
    * @key 10001848/p56c/abs2/satz1
    * @key 10001848/p56c/abs2/satz2 -/
theorem verguetung_schulfilm :
    verguetungGeschuldet (schulfilmGreift ja ja ja false false) = ja ∧ verguetungGeschuldet (schulfilmGreift ja ja ja true false) = offen := by decide

end AustrianLawLean.UrhG.Unterricht
