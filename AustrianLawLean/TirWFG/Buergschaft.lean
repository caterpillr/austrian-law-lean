import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.TirWFG.Kreditbedingungen

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Bürgschaft und Sicherstellung des Kredits (§§ 12, 22 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 28. Dezember 2026:
§ 12 (`LTI40033761`, in Kraft seit 1. Juli 2012), § 22 (`LTI40034645`, seit 21. Dezember 2012).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 12 Abs 2 (Auszug):** „auf Rückstände jedoch nur insoweit, als sie nicht länger als drei Jahre vom Zeitpunkt der Geltendmachung des
  Anspruches aus der Bürgschaft zurückliegen“.
* **§ 12 Abs 3:** „Eine Bürgschaft darf nur unter der Voraussetzung übernommen werden, dass eine Zahlung aus der Bürgschaft erst erfolgt, wenn
  der Kreditgläubiger gegen den Kreditschuldner einen Exekutionstitel erwirkt hat, seit dem Eintritt der Vollstreckbarkeit sechs Monate
  verstrichen sind und der Kreditgläubiger die Bedingungen der Bürgschaftserklärung erfüllt hat. In begründeten Ausnahmefällen kann von der
  Voraussetzung der Erwirkung eines Exekutionstitels abgesehen werden.“
* **§ 22 Abs 1 Satz 2:** „Ist die sofortige Einverleibung eines Pfandrechtes nicht möglich oder nicht zweckmäßig, so kann bis zur Einverleibung
  eine entsprechende Treuhanderklärung eines Notars oder eines Rechtsanwaltes als Sicherstellung angenommen werden.“
* **§ 22 Abs 3 (Auszug):** „Das Land Tirol darf den Vorrang für Pfandrechte zur Sicherstellung anderer Kredite nur einräumen, wenn diese Kredite
  oder zu deren Umfinanzierung vorgesehene Kredite nach dem der Erstzusicherung zugrunde liegenden Finanzierungsplan zur Finanzierung des
  Objektes einschließlich der Grundkosten erforderlich sind und die Sicherstellung des Förderungskredits gegeben ist.“

## Geltungsbeginn

§ 12 antwortet ab dem 1. Juli 2012, § 22 ab dem 21. Dezember 2012, davor `none`. § 45 Abs 9 wendet § 12 Abs 3 und § 22 Abs 3 und 4 auch auf
frühere Förderungen an (`TirWFG.Altfoerderungen`).

Die frühere Fassung des § 12 (30. Juni 2012) sprach von Darlehen statt Kredit, sonst gleich.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS): VwGH ‚Wohnbauförderungsgesetz Tirol Eigenmittelersatzdarlehen‘ und ‚Eigenmittelersatzdarlehen Tirol‘ (drei
Treffer, keiner zum TWFG 1991), Justiz ‚Eigenmittelersatzdarlehen‘ (21 Treffer, die zehn neuesten gelesen) und ‚Wohnbauförderung Tirol
Veräußerungsverbot‘ (sechs Treffer, alle gelesen), VwGH und LVwG ‚Wohnbauförderungsbeirat‘ (kein Treffer). Die Volltexte sind nach den
Suchworten durchgesehen; keiner wendet eine der hier modellierten Bestimmungen an.
Norm-Abfragen ‚TWFG 1991 §6‘, ‚§12‘, ‚§45‘ und ‚WohnbauförderungsG Tir 1991‘ (VwGH, Justiz): kein Treffer. Volltext VwGH ‚Tiroler
Wohnbauförderungsgesetz 1991‘: neun Treffer, keiner legt eine der hier modellierten Bestimmungen aus. Nach VwGH 9. Juni 1994, 94/06/0100
(Beschluss), werden Förderungen nach diesem Gesetz nicht in der Hoheitsverwaltung gewährt; das Modell verschiebt Fristen daher nach der
Zivilrechtsregel, nicht nach dem AVG.

## Lesarten

* **„nicht länger als drei Jahre … zurückliegen“:** Ein vor genau drei Jahren fälliger Rückstand ist noch gedeckt (§ 902 Abs 2 ABGB analog);
  ob sich ein Ende am Wochenende verschiebt, ist offen.
  Der Tag der Fälligkeit des Rückstands ist der Bezugstag (**Lesart**).
* **„seit dem Eintritt der Vollstreckbarkeit sechs Monate verstrichen“:** am Tag sechs Monate danach noch nicht, erst am folgenden. Ein bloßer
  Zeitablauf würde nichts verschieben; Gegenlesart: Verschiebung nach § 903 ABGB. Weil an der Frist eine Zahlung hängt, ist
  an einem freien Fristende bis zum nächsten Werktag `offen`.
* **Absehen vom Exekutionstitel:** „kann“ lässt die übrigen Voraussetzungen unberührt; ohne Titel gibt es keine Vollstreckbarkeit, aus der die
  sechs Monate laufen könnten. Das Modell antwortet dann `offen`.

## Befunde

* **Die Höchstfrist für Rückstände läuft rückwärts vom Tag der Geltendmachung** (`rueckstand_grenze`): Wer später aus der Bürgschaft fordert,
  verliert ältere Raten.

## Nicht modelliert

* § 12 Abs 1 Satz 1 („können“ übernommen werden) und Abs 2 im Übrigen: Zinsen und Verzugszinsen sind ohne zeitliche Grenze gedeckt, der
  Höchstbetrag ist der förderbare Kredit (Eingabe).
* Ob eine Sicherstellung „gegeben“ oder „geeignet“ ist: Wertungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 22 TWFG 1991 | `rueckstandGedeckt`, `zahlungNachBedingung`, `vorrangEinraeumbar`

namespace AustrianLawLean.TirWFG.Buergschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Beginn der geltenden Fassung des § 12 (`LTI40033761`). -/
def fassung12 : Datum := ⟨2012, 7, 1⟩

/-- Beginn der geltenden Fassung des § 22 (`LTI40034645`). -/
def fassung22 : Datum := ⟨2012, 12, 21⟩

/-- § 12 Abs 2: Deckt die Bürgschaft den Rückstand, der an `faellig` fällig war, wenn der Anspruch aus ihr an `geltend` erhoben wird? Endet der
    Zeitraum auf einen Samstag, Sonntag oder Feiertag, ist bis zum nächsten Werktag `offen`. Die drei Jahre sind eine Höchstgrenze: `ja`
    heißt nur, dass sich die Bürgschaft auf den Rückstand beziehen darf. `none` vor der Fassung und für einen noch nicht
    fälligen Betrag.
    @key 20000205/p12/abs2 -/
def rueckstandGedeckt (k : Fristkalender) (faellig geltend : Datum) : Option Wertung :=
  if Datum.lt geltend fassung12 || Datum.lt geltend faellig then none
  else
    let tag := Datum.toTag (Datum.plusJahre faellig 3)
    some ((Ende.aus tag (Regel.zivilrecht.ende k tag).spaet).rechtzeitig (Datum.toTag geltend))

/-- Die Lage beim Verlangen auf Zahlung aus der Bürgschaft. -/
structure Verlangen where
  /-- Exekutionstitel gegen den Kreditschuldner vorhanden, seit diesem Tag vollstreckbar. -/
  vollstreckbarSeit : Option Datum
  /-- Von der Voraussetzung des Titels wurde abgesehen (begründeter Ausnahmefall). -/
  vomTitelAbgesehen : Bool
  /-- Bedingungen der Bürgschaftserklärung erfüllt. -/
  bedingungenErfuellt : Bool

/-- § 12 Abs 3: Darf nach den Voraussetzungen der Bürgschaft am Tag `stichtag` gezahlt werden? `ja` heißt: die drei Voraussetzungen sind erfüllt.
    Endet die Frist von sechs Monaten auf einen Samstag, Sonntag oder Feiertag, ist bis zum nächsten Werktag `offen`.
    @key 20000205/p12/abs3 -/
def zahlungNachBedingung (k : Fristkalender) (stichtag : Datum) (v : Verlangen) : Option Wertung :=
  if Datum.lt stichtag fassung12 then none
  else some <|
    if !v.bedingungenErfuellt then .nein
    else
      match v.vollstreckbarSeit with
      | some t =>
        let e := Ende.aus (Datum.toTag (Datum.plusMonate t 6)) (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate t 6))).spaet
        if decide (e.spaet < Datum.toTag stichtag) then .ja
        else if v.vomTitelAbgesehen then .offen
        else if decide (e.frueh < Datum.toTag stichtag) then .offen else .nein
      | none => if v.vomTitelAbgesehen then .offen else .nein

/-- § 12 Abs 1 Satz 2: Entspricht der zu verbürgende Kapitalmarktkredit dem § 6 Abs 5? `true` heißt nur das; die Höchstgrenze
    nach Abs 2 (förderbarer Kreditbetrag) ist nicht geprüft. `none`, wenn es kein Kapitalmarktkredit ist (dazu
    sagt Abs 1 nichts) oder `Kreditbedingungen.kreditZulaessig` keine Antwort gibt.
    @key 20000205/p12/abs1 -/
def buergschaftKreditbedingung (stichtag : Datum) (kapitalmarktkredit : Bool) (k : Kreditbedingungen.Kredit) : Option Bool :=
  if !kapitalmarktkredit then none else Kreditbedingungen.kreditZulaessig stichtag k

/-- Die Sicherstellung des Förderungskredits (§ 22 Abs 1 und 5). -/
inductive Sicherstellung where
  | pfandrecht
  | treuhanderklaerung
  /-- Andere Weise, etwa Hinterlegung einer Pfandbestellungsurkunde oder Bankgarantie. -/
  | andere
  deriving DecidableEq, Repr

/-- § 22 Abs 1 und 5: Genügt die Form der Sicherstellung? Ohne grundbücherliches Eigentum oder Baurecht gilt Abs 5 (andere geeignete Weise).
    Die Treuhanderklärung genügt vorläufig, wenn die sofortige Einverleibung nicht möglich oder nicht zweckmäßig ist. Sonst ist sie, wie
    jede andere Sicherstellung beim Eigentümer, `offen`, weil nach Abs 4 die grundbücherliche bis zu einer festgelegten Höhe entfallen kann.
    @key 20000205/p22/abs1
    @key 20000205/p22/abs5 -/
def sicherstellungZulaessig (stichtag : Datum) (eigentuemerOderBauberechtigt sofortigeEinverleibungUnmoeglichOderUnzweckmaessig : Bool)
    (s : Sicherstellung) (geeignet : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung22 then none
  else some <|
    if eigentuemerOderBauberechtigt then
      match s with
      | .pfandrecht => .ja
      | .treuhanderklaerung => if sofortigeEinverleibungUnmoeglichOderUnzweckmaessig then .ja else .offen
      | .andere => .offen
    else
      match s with
      | .andere => geeignet
      | .treuhanderklaerung => .offen
      | .pfandrecht => .offen

/-- § 22 Abs 3: Darf das Land den Vorrang für ein anderes Pfandrecht einräumen? Der Text nennt nur notwendige Bedingungen: `ja` heißt
    nur, dass Abs 3 nicht entgegensteht.
    @key 20000205/p22/abs3 -/
def vorrangEinraeumbar (stichtag : Datum) (nachErstfinanzierungsplanErforderlich sicherstellungGegeben : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung22 then none
  else some (Wertung.und nachErstfinanzierungsplanErforderlich sicherstellungGegeben)

/-- § 22 Abs 2: Ist das Pfandrecht für den Kreditteil der Wohnung rechtzeitig auf dem Anteil einverleibt? Spätestens zugleich mit dem
    Wohnungseigentum. Vorausgesetzt sind ein Förderungskredit für eine Eigentumswohnung und beide Einverleibungen.
    @key 20000205/p22/abs2 -/
def anteilspfandRechtzeitig (stichtag wohnungseigentum pfandrecht : Datum) : Option Bool :=
  if Datum.lt stichtag fassung22 then none else some (!Datum.lt wohnungseigentum pfandrecht)

/-- § 22 Abs 4: Darf die grundbücherliche Sicherstellung entfallen? `grenzeCent` ist die festgelegte Höhe (`none`: nichts festgelegt, dazu
    sagt Abs 4 nichts). Über der Höhe sagt Abs 4 ebenfalls nichts (`none`). Bis zur Höhe kann sie entfallen, außer besondere Umstände sprechen
    dagegen.
    @key 20000205/p22/abs4 -/
def grundbuchEntbehrlich (stichtag : Datum) (grenzeCent : Option Nat) (kreditCent : Nat) (besondereUmstaende : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung22 then none
  else
    match grenzeCent with
    | none => none
    | some g => if g < kreditCent then none else some besondereUmstaende.nicht

/-! ## Beispiele und Sätze -/

def heute2026 : Datum := ⟨2026, 12, 28⟩

/-- Am dritten Jahrestag (hier ein Donnerstag) noch gedeckt, am Tag danach nicht; endet der Zeitraum auf einen Samstag, bleibt es bis zum
    Montag offen. -/
theorem rueckstand_grenze :
    rueckstandGedeckt kalender2026 ⟨2023, 5, 7⟩ ⟨2026, 5, 7⟩ = some .ja ∧
    rueckstandGedeckt kalender2026 ⟨2023, 5, 7⟩ ⟨2026, 5, 8⟩ = some .nein ∧
    rueckstandGedeckt kalender2026 ⟨2023, 5, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    rueckstandGedeckt kalender2026 ⟨2023, 5, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    rueckstandGedeckt kalender2026 ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = none ∧
    rueckstandGedeckt kalender2026 ⟨2008, 1, 1⟩ ⟨2012, 6, 30⟩ = none := by decide +kernel

def musterVerlangen : Verlangen :=
  { vollstreckbarSeit := some ⟨2026, 3, 10⟩, vomTitelAbgesehen := false, bedingungenErfuellt := true }

theorem sechs_monate_grenze :
    zahlungNachBedingung kalender2026 ⟨2026, 9, 10⟩ musterVerlangen = some .nein ∧
    zahlungNachBedingung kalender2026 ⟨2026, 9, 11⟩ musterVerlangen = some .ja ∧
    zahlungNachBedingung kalender2026 heute2026 { musterVerlangen with bedingungenErfuellt := false } = some .nein ∧
    zahlungNachBedingung kalender2026 heute2026 { musterVerlangen with vollstreckbarSeit := none } = some .nein ∧
    zahlungNachBedingung kalender2026 heute2026 { musterVerlangen with vollstreckbarSeit := none, vomTitelAbgesehen := true } = some .offen ∧
    zahlungNachBedingung kalender2026 ⟨2026, 9, 10⟩ { musterVerlangen with vomTitelAbgesehen := true } = some .offen ∧
    zahlungNachBedingung kalender2026 ⟨2012, 6, 30⟩ musterVerlangen = none ∧
    zahlungNachBedingung kalender2026 ⟨2012, 7, 1⟩ musterVerlangen = some .nein := by
  decide +kernel

/-- Fristende am Samstag (12. September 2026), am Sonntag und Feiertag (1. November 2026) und an einem Feiertag am Dienstag
    (8. Dezember 2026): bis zum nächsten Werktag `offen`, danach `ja`. -/
theorem sechs_monate_freier_tag :
    zahlungNachBedingung kalender2026 ⟨2026, 9, 12⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 3, 12⟩ } = some .nein ∧
    zahlungNachBedingung kalender2026 ⟨2026, 9, 14⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 3, 12⟩ } = some .offen ∧
    zahlungNachBedingung kalender2026 ⟨2026, 9, 15⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 3, 12⟩ } = some .ja ∧
    zahlungNachBedingung kalender2026 ⟨2026, 11, 2⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 5, 1⟩ } = some .offen ∧
    zahlungNachBedingung kalender2026 ⟨2026, 11, 3⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 5, 1⟩ } = some .ja ∧
    zahlungNachBedingung kalender2026 ⟨2026, 12, 9⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 6, 8⟩ } = some .offen ∧
    zahlungNachBedingung kalender2026 ⟨2026, 12, 10⟩ { musterVerlangen with vollstreckbarSeit := some ⟨2026, 6, 8⟩ } = some .ja := by
  decide +kernel

theorem sicherstellung_beispiele :
    sicherstellungZulaessig heute2026 true false .pfandrecht .offen = some .ja ∧
    sicherstellungZulaessig heute2026 true false .treuhanderklaerung .offen = some .offen ∧
    sicherstellungZulaessig heute2026 true true .treuhanderklaerung .offen = some .ja ∧
    sicherstellungZulaessig heute2026 true true .andere .ja = some .offen ∧
    sicherstellungZulaessig heute2026 false false .andere .ja = some .ja ∧
    sicherstellungZulaessig heute2026 false false .pfandrecht .ja = some .offen ∧
    vorrangEinraeumbar heute2026 .ja .ja = some .ja ∧ vorrangEinraeumbar heute2026 .ja .nein = some .nein ∧
    buergschaftKreditbedingung heute2026 true Kreditbedingungen.musterKredit = some true ∧
    buergschaftKreditbedingung heute2026 false Kreditbedingungen.musterKredit = none := by decide

theorem anteil_und_entfall :
    anteilspfandRechtzeitig heute2026 ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = some true ∧
    anteilspfandRechtzeitig heute2026 ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ = some false ∧
    grundbuchEntbehrlich heute2026 (some 1000000) 1000000 .nein = some .ja ∧
    grundbuchEntbehrlich heute2026 (some 1000000) 1000000 .ja = some .nein ∧
    grundbuchEntbehrlich heute2026 (some 1000000) 1000001 .nein = none ∧
    grundbuchEntbehrlich heute2026 none 1 .nein = none ∧
    anteilspfandRechtzeitig ⟨2012, 12, 20⟩ ⟨2012, 5, 4⟩ ⟨2012, 5, 4⟩ = none ∧
    grundbuchEntbehrlich ⟨2012, 12, 20⟩ (some 1) 1 .nein = none := by decide

end AustrianLawLean.TirWFG.Buergschaft
