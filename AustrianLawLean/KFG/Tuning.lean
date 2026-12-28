import AustrianLawLean.Grundlagen.Wertung

/-!
# Auto umbauen und typisieren: Anzeige, Genehmigung, Chip-Tuning (§ 33 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 33 (`NOR40251898`).

* **Anzeigen:** Kann der Umbau Sicherheit oder Umwelt beeinflussen, müssen Sie ihn unverzüglich dem Landeshauptmann melden, also der Landesprüfstelle. Das gilt etwa für andere Fahrwerke oder Felgen.
* **Ausnahmen** legt eine Verordnung fest, etwa für Teile mit eigener Typengenehmigung.
* **Große Änderungen:** Betreffen sie wesentliche technische Merkmale, braucht das Auto eine Einzelgenehmigung. Der alte Typenschein gilt dann nicht mehr und ist abzuliefern.
* **Verboten** sind Umbauten, die die Sicherheit verschlechtern können, und jedes Ausbauen oder Abschalten der Abgasreinigung.
* **Chip-Tuning** ist nur mit Prüfbericht erlaubt: Alle Abgaswerte müssen passen, der CO₂-Ausstoß darf nicht steigen, und das Auto muss sicher bleiben. Auch dann ist es noch zu genehmigen. Wer unerlaubtes Tuning auch nur anbietet oder bewirbt, handelt verboten.
* **Gebraucht gekauft:** Anzeigen muss, wer beim Umbau Zulassungsbesitzer war. Fahren dürfen Sie mit dem nicht genehmigten Umbau trotzdem nicht.
* **Welche Regeln:** Es zählen die Vorschriften zur Zeit der ersten Zulassung. Sie dürfen auch neuere einhalten.
* **Seit wann:** Die Fassung gilt seit 21. April 2023. Neu war damals, dass Chip-Tuning den Ausstoß von Treibhausgasen nicht erhöhen darf. Für frühere Zeiten ist das Modell nicht geprüft.
* **Was hier fehlt:** Strafen (§ 134 KFG), das Ende der Betriebserlaubnis und was die Versicherung nach einem nicht genehmigten Umbau zahlt.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §33` 18 Treffer, OGH 0, VfGH 0, alle gelesen.

* **VwGH Ra 2022/02/0041, 29. 11. 2022** (`ECLI:AT:VWGH:2022:RA2022020041.L01`): Ein Auto mit einer anzeigepflichtigen, aber nicht angezeigten und genehmigten Änderung entspricht nicht den Vorschriften. Der Zulassungsbesitzer ist strafbar. Ebenso VwGH Ra 2024/02/0245, 1. 9. 2026 (`ECLI:AT:VWGH:2026:RA2024020245.L01`). Eine Tönungsfolie ist nicht in jedem Fall unzulässig (`ECLI:AT:VWGH:2022:RA2022020041.L06`).
* **VwGH 91/02/0056, 27. 2. 1992** (`ECLI:AT:VWGH:1992:1991020056.X02`): Anzeigen muss, wer »im Zeitpunkt der Vornahme der Änderung Zulassungsbesitzer ist«. Ein Käufer ist nicht strafbar, weil er Umbauten des Vorbesitzers nicht angezeigt hat.
* **VwGH 3324/80, 1. 4. 1981** (`ECLI:AT:VWGH:1981:1980003324.X01`): Auch ein abnehmbarer Planenaufbau von etwa 1400 kg ist anzuzeigen, weil er das Eigengewicht ändert.
* **VwGH Ra 2024/02/0236, 22. 1. 2025** (`ECLI:AT:VWGH:2025:RA2024020236.L06`): Wer selbst fährt, kann als Lenker und als Zulassungsbesitzer bestraft werden.

## Zweifel

* **Welche Fälle die Verordnung ausnehmen darf:** Im Gesetz steht nach Z 1 „und“, nach Z 2 „oder“. So steht es auch im Bundesgesetzblatt (BGBl I Nr. 103/1997, Z 31, und BGBl I Nr. 19/2019, Z 19). Bis 1997 gab es nur Z 1 „und“ Z 2; Z 3 kam damals dazu. Das Modell liest: Z 1 muss immer erfüllt sein, dazu Z 2 oder Z 3. Ist nur Z 3 erfüllt, bleibt das Ergebnis `offen`.
* **Wesentliches technisches Merkmal und Einfluss auf die Sicherheit** beurteilt der Sachverständige. Eingaben des Modells.
* **Nicht zugelassenes Auto:** Nach § 33 Abs 7 gelten die Regeln sinngemäß, „wenn die Anzeige gemäß Abs. 1 vom rechtmäßigen Besitzer des Fahrzeuges erstattet wird“. Ob er anzeigen muss oder nur kann, sagt der Satz nicht. Das Modell gibt `offen` an.
* **Werbeverbot bei Umbauten am Antrieb:** Verboten ist auch das Anbieten einer Veränderung, die die Wirkung der Abgasreinigung herabsetzen könnte. Ob ein Umbau am Motor das tut, hängt vom Teil ab. Das Modell gibt dann `offen` an.
* **Unverzüglich** heißt ohne unnötigen Aufschub. Eine Zahl in Tagen steht nicht im Gesetz.

## Nicht modelliert

* @nicht-modelliert 10011384/p33/abs1/z3/satz2: Der Bescheid ist in Kopie mitzuführen.
* @nicht-modelliert 10011384/p33/abs3/satz2: Neuer Zulassungsschein bei der Landesprüfstelle.
* @nicht-modelliert 10011384/p33/abs3/satz3: Kosten der Chipkarte.
* @nicht-modelliert 10011384/p33/abs3/satz4: Im Zulassungsschein werden nur die Genehmigungsdaten geändert.
* @nicht-modelliert 10011384/p33/abs3/satz5: Vermerk in der Zulassungsevidenz.
* @nicht-modelliert 10011384/p33/abs3/satz6: Ungültige Daten im Genehmigungsdokument.
* @nicht-modelliert 10011384/p33/abs3a/satz2: Eintrag in der Genehmigungsdatenbank.
* @nicht-modelliert 10011384/p33/abs3a/s1/satz1: Neuer Zulassungsschein.
* @nicht-modelliert 10011384/p33/abs3a/s1/satz2: Ungültige Daten im Genehmigungsdokument.
* @nicht-modelliert 10011384/p33/abs3a/s1/satz3: Kosten nach dem Tarif einer Verordnung.
* @nicht-modelliert 10011384/p33/abs4/satz1: Der Landeshauptmann holt ein Gutachten ein.
* @nicht-modelliert 10011384/p33/abs4/z1: Frage an den Gutachter; ihre Antwort ist Eingabe von `folge`.
* @nicht-modelliert 10011384/p33/abs4/z2: Frage an den Gutachter; ihre Antwort ist Eingabe von `folge`.
* @nicht-modelliert 10011384/p33/abs4/z3: Frage an den Gutachter, ob die Vorschriften eingehalten sind.
* @nicht-modelliert 10011384/p33/abs5: Für einzeln genehmigte Fahrzeuge gelten dieselben Regeln sinngemäß.
* @nicht-modelliert 10011384/p33/abs8: Ein abgebrochenes Verfahren wird vermerkt.
* Welche Teile die Verordnung (KDV) wirklich ausnimmt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 33 KFG: Umbau am Auto (Anzeige beim Landeshauptmann, Einzelgenehmigung, Verbot), Chip-Tuning, Werbeverbot, wer anzeigen muss | `umbau_folgen`, `umbau_verboten`, `chiptuning_pruefbericht`, `umbau_vorbesitzer`

namespace AustrianLawLean.KFG.Tuning

open Grundlagen.Wertung (Wertung)

/-- Was an der Änderung geprüft wird, bevor die Verordnung sie ausnehmen darf (Abs 1). -/
structure Teil where
  /-- Z 1 lit a: Sie betrifft keine wesentlichen technischen Merkmale. -/
  nichtWesentlich : Bool
  /-- Z 1 lit b: Sie verstößt nicht gegen Gesetz und Verordnungen. -/
  vorschriftsgemaess : Bool
  /-- Z 1 lit c: Sie setzt Sicherheit und Umweltverträglichkeit nicht herab. -/
  nichtHerabgesetzt : Bool
  /-- Z 2: Eine Typengenehmigung ist vorgesehen. -/
  typengenehmigungVorgesehen : Bool
  /-- Z 2: Das Teil hat sie. -/
  typengenehmigt : Bool
  /-- Z 3: von der Behörde für diese Type als geeignet erklärt oder an einem einzelnen Fahrzeug schon genehmigt. -/
  geeignetErklaert : Bool
  deriving DecidableEq, Repr

/-- § 33 Abs 1: Darf die Verordnung diese Änderung von der Anzeige ausnehmen? Z 1 und dazu Z 2 oder Z 3. Nur Z 3 ohne Z 1 bleibt offen, weil das Gesetz „und“ und „oder“ nicht klar ordnet.
    * @key 10011384/p33/abs1/z1/satz1
    * @key 10011384/p33/abs1/z1/lita
    * @key 10011384/p33/abs1/z1/litb
    * @key 10011384/p33/abs1/z1/litc
    * @key 10011384/p33/abs1/z2
    * @key 10011384/p33/abs1/z3/satz1 -/
def ausnahmeZulaessig (t : Teil) : Wertung :=
  let z1 := t.nichtWesentlich && t.vorschriftsgemaess && t.nichtHerabgesetzt
  let z2 := !t.typengenehmigungVorgesehen || t.typengenehmigt
  if z1 && (z2 || t.geeignetErklaert) then .ja else if t.geeignetErklaert then .offen else .nein

/-- § 33 Abs 1: Muss die Änderung angezeigt werden? Wenn sie Sicherheit oder Umwelt beeinflussen kann und keine Verordnung sie ausnimmt.
    * @key 10011384/p33/abs1/satz1 -/
def anzeigepflichtig (kannBeeinflussen : Wertung) (durchVerordnungAusgenommen : Bool) : Wertung := Wertung.und kannBeeinflussen (Wertung.ofBool (!durchVerordnungAusgenommen))

/-- Wer mit dem Auto zu tun hat. -/
inductive Person where
  /-- Zulassungsbesitzer zur Zeit des Umbaus. -/
  | besitzerBeimUmbau
  /-- Späterer Käufer. -/
  | spaetererKaeufer
  /-- Rechtmäßiger Besitzer eines genehmigten, nicht zugelassenen Autos. -/
  | besitzerOhneZulassung
  /-- Werkstatt, die umgebaut hat. -/
  | werkstatt
  deriving DecidableEq, Repr

/-- § 33 Abs 1 und 7: Wer muss anzeigen? Wer beim Umbau Zulassungsbesitzer war. Ist das Auto nicht zugelassen, kann der rechtmäßige Besitzer anzeigen; ob er muss, bleibt `offen`.
    * @key 10011384/p33/abs7 -/
def mussAnzeigen (zugelassen : Bool) (p : Person) : Wertung :=
  if zugelassen then Wertung.ofBool (p == .besitzerBeimUmbau) else if p == .besitzerOhneZulassung then .offen else .nein

/-- § 33 Abs 1a: Kann ausnahmsweise der Landeshauptmann eines anderen Landes zuständig sein? Nur in begründeten Einzelfällen: Das Auto ist nachweislich vorübergehend dort und wird dort umgebaut, der Besitzer arbeitet dort, oder er wohnt so am Rand, dass der Weg unzumutbar weit wäre.
    * @key 10011384/p33/abs1a/satz1
    * @key 10011384/p33/abs1a/z1
    * @key 10011384/p33/abs1a/z2/satz1
    * @key 10011384/p33/abs1a/z2/lita
    * @key 10011384/p33/abs1a/z2/litb -/
def anderesLandMoeglich (fahrzeugVoruebergehendDort dortUmgebaut arbeitetDort randlage : Bool) (wegUnzumutbar : Wertung) : Wertung :=
  if !fahrzeugVoruebergehendDort then .nein else Wertung.oder (Wertung.ofBool (dortUmgebaut || arbeitetDort)) (Wertung.und (Wertung.ofBool randlage) wegUnzumutbar)

/-! ### Was verboten ist -/

/-- Art des Eingriffs. -/
inductive Eingriff where
  /-- Fahrwerk, Felgen, Anbauten und Ähnliches. `kannSicherheitVerschlechtern`: Bremsen, Lenkung oder andere Teile können dadurch schlechter wirken. -/
  | umbau (kannSicherheitVerschlechtern : Wertung)
  /-- An Motor, Auspuff oder Abgasreinigung. `kannSicherheitVerschlechtern`: etwa mehr Leistung als die Bremsen vertragen. `kannAbgaseVerschlechtern`: Das Abgasverhalten kann schlechter werden. -/
  | antrieb (kannSicherheitVerschlechtern kannAbgaseVerschlechtern : Wertung)
  /-- Partikelfilter, Katalysator oder andere Abgasreinigung ausgebaut oder abgeschaltet. -/
  | abgasreinigungWeg
  /-- Mehr Leistung durch andere Software. Prüfbericht eines benannten technischen Dienstes; `abgaswerte`: alle Vorschriften eingehalten; `co2`: keine Zunahme der Treibhausgase (verlangt seit 21. April 2023). `kannSicherheitVerschlechtern`: wie beim Antrieb. -/
  | chipTuning (pruefbericht abgaswerte co2 : Bool) (kannSicherheitVerschlechtern : Wertung)
  deriving DecidableEq, Repr

/-- § 33 Abs 6 und 6a: Ist der Eingriff zulässig? Fassung seit 21. April 2023. Er darf weder die Sicherheit noch die Abgase verschlechtern können; Chip-Tuning braucht dazu den Prüfbericht. Ob er auch anzuzeigen und zu genehmigen ist, sagt `folge`.
    * @key 10011384/p33/abs6
    * @key 10011384/p33/abs6a/satz1
    * @key 10011384/p33/abs6a/satz2
    * @key 10011384/p33/abs6a/satz3 -/
def zulaessig : Eingriff → Wertung
  | .umbau w => Wertung.nicht w
  | .antrieb s a => Wertung.und (Wertung.nicht s) (Wertung.nicht a)
  | .abgasreinigungWeg => .nein
  | .chipTuning p a c s => Wertung.und (Wertung.ofBool (p && a && c)) (Wertung.nicht s)

/-- § 33 Abs 6a Satz 4 und 5: Ist es verboten, den Eingriff oder die Teile dafür zu verkaufen, anzubieten oder zu bewerben? Ja, wenn es um das Ausschalten der Abgasreinigung oder um Chip-Tuning geht, das dieser Absatz nicht erlaubt. Kann ein anderer Eingriff am Antrieb die Abgase verschlechtern, bleibt es `offen`. Für Umbauten an Fahrwerk oder Aufbau steht hier kein Werbeverbot.
    * @key 10011384/p33/abs6a/satz4
    * @key 10011384/p33/abs6a/satz5 -/
def anbietenVerboten : Eingriff → Wertung
  | .abgasreinigungWeg => .ja
  | .chipTuning p a c _ => Wertung.ofBool (!(p && a && c))
  | .antrieb _ a => if a == .nein then .nein else .offen
  | .umbau _ => .nein

/-- Ist es Chip-Tuning? -/
def istChipTuning : Eingriff → Bool
  | .chipTuning .. => true
  | _ => false

/-! ### Was nach dem Umbau zu tun ist -/

/-- Was das Gesetz verlangt. -/
inductive Folge where
  | nichts
  /-- Anzeigen; der Landeshauptmann genehmigt. -/
  | anzeigeUndGenehmigung
  /-- Anzeigen; das Auto braucht eine Einzelgenehmigung, der alte Typenschein ist abzuliefern. -/
  | einzelgenehmigung
  /-- Unzulässig, auch mit Anzeige. -/
  | verboten
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 33 Abs 1, 2, 3, 6 und 6a: Was folgt aus dem Umbau? Eine Verordnung kann nur Änderungen ausnehmen, die keine wesentlichen technischen Merkmale betreffen (Abs 1 Z 1 lit a); sonst zählt `ausgenommen` nicht. Chip-Tuning ohne Anzeigepflicht bleibt `offen`, weil Abs 6a auch dort von einer Genehmigung spricht.
    * @key 10011384/p33/abs2/satz1
    * @key 10011384/p33/abs3/satz1 -/
def folge (e : Eingriff) (kannBeeinflussen : Wertung) (ausgenommen : Bool) (wesentlichesMerkmal : Wertung) : Folge :=
  match zulaessig e, anzeigepflichtig kannBeeinflussen (ausgenommen && wesentlichesMerkmal == .nein), wesentlichesMerkmal with
  | .nein, _, _ => .verboten
  | .offen, _, _ => .offen
  | .ja, .nein, _ => if istChipTuning e then .offen else .nichts
  | .ja, .offen, _ => .offen
  | .ja, .ja, .ja => .einzelgenehmigung
  | .ja, .ja, .nein => .anzeigeUndGenehmigung
  | .ja, .ja, .offen => .offen

/-- § 33 Abs 2 Satz 2: Ist der alte Typenschein abzuliefern? Er verliert mit der Einzelgenehmigung seine Gültigkeit.
    * @key 10011384/p33/abs2/satz2 -/
def altesDokumentAbliefern (f : Folge) : Bool := f == .einzelgenehmigung

/-- § 33 Abs 4: Genügt es, wenn der Umbau diese Vorschriften einhält? Im Regelfall die Vorschriften zur Zeit der ersten Zulassung, freiwillig auch spätere. Ist etwas anderes vorgeschrieben, sagt der Satz nichts.
    * @key 10011384/p33/abs4/s1 -/
def vorschriftenGenuegen (andersVorgeschrieben haeltErstzulassungEin haeltSpaetereEin : Bool) : Wertung := if andersVorgeschrieben then .offen else Wertung.ofBool (haeltErstzulassungEin || haeltSpaetereEin)

/-- § 33 Abs 3a Satz 1 und 3: Muss der Landeshauptmann die Daten auf Antrag ändern, obwohl am Auto nichts geändert wurde? Als historisches Fahrzeug, nach einer Änderung der Vorschriften oder bei einem wirtschaftlich begründeten festen Wert statt einer Spanne.
    * @key 10011384/p33/abs3a/satz1
    * @key 10011384/p33/abs3a/satz3
    * @key 10011384/p33/abs3a/z1
    * @key 10011384/p33/abs3a/z2 -/
def datenAendernOhneUmbau (antrag historisch neueVorschrift festerWert wirtschaftlichBegruendet : Bool) : Wertung :=
  if antrag && (historisch || neueVorschrift) then .ja else if festerWert && wirtschaftlichBegruendet then (if antrag then .ja else .offen) else .nein

/-! ### Sätze -/

/-- **Folgen:** Die Verordnung nimmt den Umbau aus: nichts. Sonst Anzeige und Genehmigung. Bei wesentlichen Merkmalen braucht es immer die Einzelgenehmigung mit neuem Dokument, denn die darf keine Verordnung ausnehmen. -/
theorem umbau_folgen :
    folge (.umbau .nein) .ja true .nein = .nichts ∧ folge (.umbau .nein) .nein false .ja = .nichts ∧ folge (.umbau .nein) .ja false .nein = .anzeigeUndGenehmigung ∧ folge (.umbau .nein) .ja false .ja = .einzelgenehmigung ∧
    folge (.umbau .nein) .offen false .nein = .offen ∧ folge (.umbau .nein) .ja false .offen = .offen ∧ folge (.umbau .offen) .ja false .nein = .offen ∧ folge (.umbau .nein) .ja true .ja = .einzelgenehmigung ∧ folge (.umbau .nein) .ja true .offen = .offen ∧
    altesDokumentAbliefern .einzelgenehmigung = true ∧ altesDokumentAbliefern .anzeigeUndGenehmigung = false := by decide

/-- **Verboten:** Was Sicherheit oder Abgase verschlechtern kann, wird auch durch eine Anzeige nicht erlaubt. -/
theorem umbau_verboten :
    folge (.umbau .ja) .ja false .nein = .verboten ∧ folge (.umbau .ja) .ja true .nein = .verboten ∧ folge (.antrieb .nein .ja) .ja false .nein = .verboten ∧ folge (.antrieb .ja .nein) .ja false .nein = .verboten ∧ folge (.antrieb .offen .nein) .ja false .nein = .offen ∧ folge (.antrieb .nein .nein) .ja false .nein = .anzeigeUndGenehmigung ∧
    folge .abgasreinigungWeg .ja false .nein = .verboten ∧ anbietenVerboten .abgasreinigungWeg = .ja ∧ anbietenVerboten (.umbau .ja) = .nein ∧ anbietenVerboten (.antrieb .ja .nein) = .nein ∧ anbietenVerboten (.antrieb .nein .ja) = .offen ∧ anbietenVerboten (.antrieb .nein .offen) = .offen := by decide

/-- **Chip-Tuning:** nur mit Prüfbericht, eingehaltenen Abgaswerten, ohne mehr CO₂ und ohne Nachteil für die Sicherheit. Fehlt eine der ersten drei Bedingungen, ist auch Anbieten und Bewerben verboten. -/
theorem chiptuning_pruefbericht :
    zulaessig (.chipTuning true true true .nein) = .ja ∧ zulaessig (.chipTuning false true true .nein) = .nein ∧ zulaessig (.chipTuning true false true .nein) = .nein ∧ zulaessig (.chipTuning true true false .nein) = .nein ∧ zulaessig (.chipTuning true true true .ja) = .nein ∧ zulaessig (.chipTuning true true true .offen) = .offen ∧
    folge (.chipTuning true true true .nein) .ja false .nein = .anzeigeUndGenehmigung ∧ folge (.chipTuning true true true .nein) .nein false .nein = .offen ∧ folge (.chipTuning true true true .nein) .ja true .nein = .offen ∧
    anbietenVerboten (.chipTuning true true true .nein) = .nein ∧ anbietenVerboten (.chipTuning false true true .nein) = .ja ∧ anbietenVerboten (.chipTuning true false true .nein) = .ja ∧ anbietenVerboten (.chipTuning true true false .nein) = .ja := by decide

/-- **Ausnahme durch Verordnung:** Z 1 und dazu Z 2 oder Z 3. Fehlt etwas aus Z 1, bleibt es offen, wenn die Behörde das Teil für geeignet erklärt hat. -/
theorem umbau_verordnung :
    ausnahmeZulaessig ⟨true, true, true, true, true, false⟩ = .ja ∧ ausnahmeZulaessig ⟨true, true, true, false, false, false⟩ = .ja ∧ ausnahmeZulaessig ⟨true, true, true, true, false, false⟩ = .nein ∧ ausnahmeZulaessig ⟨true, true, true, true, false, true⟩ = .ja ∧
    ausnahmeZulaessig ⟨false, true, true, true, true, false⟩ = .nein ∧ ausnahmeZulaessig ⟨true, false, true, true, true, false⟩ = .nein ∧ ausnahmeZulaessig ⟨true, true, false, true, true, false⟩ = .nein ∧ ausnahmeZulaessig ⟨false, true, true, true, true, true⟩ = .offen := by decide

/-- **Vorbesitzer:** Anzeigen muss, wer beim Umbau Zulassungsbesitzer war, nicht der spätere Käufer und nicht die Werkstatt. Beim nicht zugelassenen Auto bleibt offen, ob der Besitzer muss. -/
theorem umbau_vorbesitzer :
    mussAnzeigen true .besitzerBeimUmbau = .ja ∧ mussAnzeigen true .spaetererKaeufer = .nein ∧ mussAnzeigen true .werkstatt = .nein ∧ mussAnzeigen true .besitzerOhneZulassung = .nein ∧
    mussAnzeigen false .besitzerOhneZulassung = .offen ∧ mussAnzeigen false .besitzerBeimUmbau = .nein ∧ anzeigepflichtig .ja false = .ja ∧ anzeigepflichtig .ja true = .nein ∧ anzeigepflichtig .nein false = .nein := by decide

/-- **Anderes Bundesland:** möglich, wenn das Auto vorübergehend dort ist und dort umgebaut wurde, der Besitzer dort arbeitet oder der Weg vom Rand des Landes unzumutbar weit ist. -/
theorem umbau_anderes_land :
    anderesLandMoeglich true true false false .nein = .ja ∧ anderesLandMoeglich true false true false .nein = .ja ∧ anderesLandMoeglich true false false true .ja = .ja ∧ anderesLandMoeglich true false false true .offen = .offen ∧
    anderesLandMoeglich true false false false .ja = .nein ∧ anderesLandMoeglich false true true true .ja = .nein := by decide

/-- **Vorschriften und Daten:** Es zählt die erste Zulassung, neuere Vorschriften genügen auch. Ohne Umbau werden Daten nur in drei Fällen geändert. -/
theorem umbau_vorschriften :
    vorschriftenGenuegen false true false = .ja ∧ vorschriftenGenuegen false false true = .ja ∧ vorschriftenGenuegen false false false = .nein ∧ vorschriftenGenuegen true true true = .offen ∧
    datenAendernOhneUmbau true true false false false = .ja ∧ datenAendernOhneUmbau true false true false false = .ja ∧ datenAendernOhneUmbau true false false true true = .ja ∧ datenAendernOhneUmbau false false false true true = .offen ∧
    datenAendernOhneUmbau true false false true false = .nein ∧ datenAendernOhneUmbau true false false false true = .nein ∧ datenAendernOhneUmbau false true true false false = .nein ∧ datenAendernOhneUmbau true false false false false = .nein := by decide

end AustrianLawLean.KFG.Tuning
