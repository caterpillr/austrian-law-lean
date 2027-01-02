import AustrianLawLean.Grundlagen.Wertung

/-!
# An wen Hersteller, Depositeur und Großhändler abgeben dürfen; Versorgungspflicht (§§ 57, 57a, 57b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 57 (`NOR40259212`), § 57a (`NOR40257546`), § 57b (`NOR40096653`).

* **§ 57 Abs 1:** „Arzneimittel dürfen vom Hersteller, Depositeur oder Arzneimittel-Großhändler nur abgegeben werden an …“ die in Z 1 bis 10 Genannten (Apotheken, befugte Drogisten, Hersteller,
  Großhändler, Gebietskörperschaften zu den Zwecken der lit a bis d, Grundversorger, Bundesheer, Innenministerium, Vollzug, wissenschaftliche Institute, Notarztdienste für Suchtmittel,
  Suchthilfeeinrichtungen ohne Suchtmittel).
* **Abs 2 bis 7:** weitere Wege für Blut und Gewebe an Krankenanstalten ohne Anstaltsapotheke, radioaktive Arzneimittel (nur an Bewilligungsinhaber nach dem StrSchG 2020, Abs 1 und 2 gelten dafür
  nicht), Gewerbetreibende (Bandagisten, Orthopädieschuhmacher, …) für nicht apothekenpflichtige Arzneimittel, Dentalarzneimittel an Zahnärzte, medizinische Gase, Prüfarzneimittel.
* **§ 57a Abs 1:** Zulassungs- oder Registrierungsinhaber und die Großhändler, die die Spezialität vertreiben, „haben im Rahmen ihrer jeweiligen Verantwortung eine angemessene und kontinuierliche
  Bereitstellung … sicherzustellen“.
* **§ 57b:** Menschliche Zellen und Gewebe nach dem Gewebesicherheitsgesetz fallen nicht unter den Abschnitt.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu §§ 57, 57a und 57b: nur VwGH 88/18/0316 (ECLI:AT:VWGH:1988:1988180316.X01, X04) zum früheren § 57 Abs 4 (Verantwortlichkeit des gewerberechtlichen Geschäftsführers und Rezept bei Fütterungsarzneimitteln); für die hier modellierten Abnehmer nichts.

## Spannungen

Keine gefunden.

## Zeitliche Geltung

§ 95 Abs 22 (BGBl. I Nr. 186/2023, mit dem auch das Tierarzneimittelgesetz erlassen wurde) ließ § 57 Abs 1 Z 1a und Z 5 lit d mit 1. Jänner 2024 außer Kraft treten. § 95 Abs 24 (BGBl. I
Nr. 193/2023) nahm das zurück: § 57 Abs 1 Z 1, Z 1a und Z 5 lit d in der Fassung jenes Bundesgesetzes „treten nicht in Kraft“. Beide Stellen gelten daher weiter (`NOR40259212`).

## Annahmen

* **Krisenverordnung:** Die §§ 94d und 94e lassen für Krisen Abweichungen durch Verordnung oder Gesetz zu; ist eine möglich (`krisenAusnahme`), wird aus `verboten` `offen`.
* **Drogisten und andere Befugte (Z 2):** Sie sind „gemäß § 59 Abs. 3“ nur für freigegebene Arzneimittel abgabebefugt. Ob der Großhandel ihnen auch andere liefern darf, sagt Z 2 nicht; das
  Ergebnis ist dann `offen`.
* **Bandagisten und andere (Abs 4):** „die diese Gewerbetreibenden für die Ausübung ihrer Tätigkeit benötigen“ und nicht apothekenpflichtig im Kleinverkauf sind Eingaben der Ware und des Abnehmers.

## Nicht modelliert

* @nicht-modelliert p57a/abs2: Verordnungsermächtigung.
* @nicht-modelliert p57a/abs3: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 57a, 57b AMG: Abgabe durch den Großhandel an jede Abnehmerart, Versorgungspflicht | `amg_grosshandel_nicht_an_verbraucher`, `amg_radioaktive_nur_strahlenschutz`

namespace AustrianLawLean.AMG.Grosshandel

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wozu eine Gebietskörperschaft die Arzneimittel braucht (§ 57 Abs 1 Z 5). -/
inductive Zweck where
  /-- lit a: Impfprophylaxe oder Seuchenbekämpfung. -/
  | impfungOderSeuche
  /-- lit b: humanitäre Hilfe im Ausland. -/
  | katastrophenhilfeAusland
  /-- lit c: Versorgung im Inland, unbedingt erforderlich wegen Katastrophe, Terror, Krieg oder Pandemie. -/
  | versorgungInKrise
  /-- lit d: Aufgaben nach dem Tierschutzgesetz. -/
  | tierschutz
  /-- Anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- Der Abnehmer. -/
inductive Abnehmer where
  /-- Öffentliche Apotheke, Anstaltsapotheke oder tierärztliche Hausapotheke (Z 1). -/
  | apotheke
  /-- Person, die den tierärztlichen Beruf nach § 14 Abs 5 Z 4 Tierärztegesetz ausübt (Z 1a). -/
  | tierarzt
  /-- Drogist oder anderer nach § 59 Abs 3 befugter Gewerbetreibender (Z 2). -/
  | drogistBefugt
  /-- Hersteller (Z 3): `zurHerstellung`: ausschließlich zur Herstellung von Arzneimitteln; `handelsbefugt`: nach der GewO zum Handel mit Arzneimitteln befugt. -/
  | hersteller (zurHerstellung handelsbefugt : Bool)
  /-- Arzneimittel-Großhändler (Z 4). -/
  | grosshaendler
  /-- Gebietskörperschaft mit Zweck (Z 5). -/
  | gebietskoerperschaft (zweck : Zweck)
  /-- Unternehmen der Grundversorgung mit Vertrag nach Z 5a für den Bedarf der eigenen Mitarbeiter (`vertragErfuellt`). -/
  | grundversorger (vertragErfuellt : Bool)
  /-- Einrichtungen des Bundesheeres zur Arzneimittelversorgung (Z 6). -/
  | bundesheer
  /-- Innenministerium, nachgeordnete Behörden und Betreuungseinrichtungen (Z 6a); `benoetigt`: zur Aufgabenerfüllung. -/
  | innenministerium (benoetigt : Bool)
  /-- Vollzug von Haft und freiheitsentziehenden Maßnahmen (Z 7); `benoetigt`. -/
  | vollzug (benoetigt : Bool)
  /-- Wissenschaftliche Institute, Untersuchungsanstalten, AGES (Z 8); `benoetigt`. -/
  | wissenschaft (benoetigt : Bool)
  /-- Organisierter Notarztdienst (Z 9). -/
  | notarztdienst
  /-- Einrichtung nach § 15 SMG mit hinreichend vertrautem Arzt, zur Schadensminimierung (Z 10). -/
  | suchthilfe
  /-- Krankenanstalt ohne Anstaltsapotheke (Abs 2, 6, 7). -/
  | krankenanstaltOhneApotheke
  /-- Bandagist, Orthopädieschuhmacher, Orthopädietechniker, Zahntechniker, Fußpfleger oder Masseur (Abs 4); `benoetigtFuerTaetigkeit`. -/
  | handwerk (benoetigtFuerTaetigkeit : Bool)
  /-- Zahnarzt, Facharzt für Zahn-, Mund- und Kieferheilkunde, Dentist oder Zahnambulatorium (Abs 5). -/
  | zahnbehandler
  /-- Gewerbetreibender, der zur Abgabe komprimierter technischer Gase berechtigt ist (Abs 6). -/
  | gasGewerbe
  /-- Prüfer einer klinischen Prüfung (Abs 7). -/
  | pruefer
  /-- Verbraucher oder ein sonst in keiner Bestimmung Genannter. -/
  | verbraucher
  deriving DecidableEq, Repr

/-- Die Ware. -/
inductive Ware where
  /-- Ein gewöhnliches Arzneimittel; `apothekenpflichtig`: Abgabe im Kleinverkauf den Apotheken vorbehalten. -/
  | gewoehnlich (apothekenpflichtig : Bool)
  /-- Suchtmittel oder suchtmittelhaltiges Arzneimittel. -/
  | suchtmittel
  /-- Radioaktives Arzneimittel. -/
  | radioaktiv
  /-- Vollblutkonserve, Zellsuspension, Einzelspenderzubereitung oder natives Gewebe (Abs 2). -/
  | blutOderNativesGewebe
  /-- Dentalarzneimittel; `rezeptpflichtig`; `nurZurAnwendungAmPatienten`: ausschließlich zur Anwendung durch die Zahnbehandler bestimmt. -/
  | dental (rezeptpflichtig nurZurAnwendungAmPatienten : Bool)
  /-- Medizinisches Gas. -/
  | medizinischesGas
  /-- Arzneimittel zur klinischen Prüfung. -/
  | pruefarzneimittel
  /-- Menschliche Zellen oder Gewebe nach dem Gewebesicherheitsgesetz (§ 57b). -/
  | gewebeNachGSG
  deriving DecidableEq, Repr

/-- Ergebnis zur Abgabe an den Abnehmer. -/
inductive Belieferung where
  | erlaubt
  | verboten
  /-- Nicht entschieden: anderes Gesetz (§ 57b), mögliche Krisenausnahme oder Drogist ohne Freigabe des Mittels. -/
  | offen
  deriving DecidableEq, Repr

/-- Steht der Abnehmer in Abs 1 (gilt für alle nicht radioaktiven Arzneimittel)?
    * @key p57/abs1/satz1
    * @key p57/abs1/z1
    * @key p57/abs1/z1a
    * @key p57/abs1/z2
    * @key p57/abs1/z3
    * @key p57/abs1/z4
    * @key p57/abs1/z5/satz1
    * @key p57/abs1/z5/lita
    * @key p57/abs1/z5/litb
    * @key p57/abs1/z5/litc
    * @key p57/abs1/z5/litd
    * @key p57/abs1/z5a
    * @key p57/abs1/z6
    * @key p57/abs1/z6a
    * @key p57/abs1/z7
    * @key p57/abs1/z8
    * @key p57/abs1/z9
    * @key p57/abs1/z10 -/
def nachAbs1 : Abnehmer → Ware → Bool
  | .apotheke, _ | .tierarzt, _ | .drogistBefugt, _ | .grosshaendler, _ | .bundesheer, _ => true
  | .hersteller herst handel, _ => herst || handel
  | .gebietskoerperschaft z, _ => z != .anderer
  | .grundversorger v, _ => v
  | .innenministerium b, _ | .vollzug b, _ | .wissenschaft b, _ => b
  | .notarztdienst, w => w == .suchtmittel
  | .suchthilfe, w => w != .suchtmittel
  | _, _ => false

/-- Die zusätzlichen Wege der Abs 2 und 4 bis 7.
    * @key p57/abs2/satz1
    * @key p57/abs2/z1
    * @key p57/abs2/z2
    * @key p57/abs4
    * @key p57/abs5/satz1
    * @key p57/abs5/z1
    * @key p57/abs5/z2
    * @key p57/abs5/s1
    * @key p57/abs6
    * @key p57/abs7 -/
def nachAbs2bis7 : Abnehmer → Ware → Bool
  | .krankenanstaltOhneApotheke, .blutOderNativesGewebe => true
  | .krankenanstaltOhneApotheke, .medizinischesGas => true
  | .krankenanstaltOhneApotheke, .pruefarzneimittel => true
  | .pruefer, .pruefarzneimittel => true
  | .gasGewerbe, .medizinischesGas => true
  | .handwerk benoetigt, .gewoehnlich apothekenpflichtig => benoetigt && !apothekenpflichtig
  | .zahnbehandler, .dental rx nur => !rx && nur
  | _, _ => false

/-- § 57 Abs 1 bis 7 und § 57b: Darf der Hersteller, Depositeur oder Arzneimittel-Großhändler diese Ware an diesen Abnehmer abgeben? `strahlenschutzBewilligung`: Der Abnehmer hat eine Bewilligung
    für den Umgang mit radioaktiven Stoffen (Abs 3). `krisenAusnahme`: Eine Abweichung nach §§ 94d oder 94e kommt in Betracht.
    * @key p57/abs3/satz1
    * @key p57/abs3/satz2
    * @key p57b/t1 -/
def belieferung (a : Abnehmer) (w : Ware) (strahlenschutzBewilligung krisenAusnahme : Bool) : Belieferung :=
  match w with
  | .gewebeNachGSG => .offen
  | .radioaktiv => if strahlenschutzBewilligung then .erlaubt else if krisenAusnahme then .offen else .verboten
  | w =>
    if a = .drogistBefugt && w != .gewoehnlich false then .offen
    else if nachAbs1 a w || nachAbs2bis7 a w then .erlaubt else if krisenAusnahme then .offen else .verboten

/-- § 57 Abs 8: Dürfen Rettungs- und Krankenbeförderungsdienste einer Gebietskörperschaft aus einer Anstaltsapotheke beziehen? Nur die zur Aufgabe nötigen Arzneimittel aus Anstaltsapotheken von
    Krankenanstalten, deren Träger diese Gebietskörperschaft ist; sonst gibt Abs 8 nichts her (`offen`).
    * @key p57/abs8 -/
def rettungsdienstBezug (benoetigtFuerRettung traegerDieselbeKoerperschaft : Bool) : Wertung :=
  if benoetigtFuerRettung && traegerDieselbeKoerperschaft then .ja else .offen

/-- Wen die Versorgungspflicht treffen kann. -/
inductive Anbieter where
  /-- Zulassungs- oder Registrierungsinhaber. -/
  | inhaber
  /-- Arzneimittel-Großhändler oder Arzneimittel-Vollgroßhändler. -/
  | grosshaendler
  /-- Anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 57a Abs 1: Muss er eine angemessene und kontinuierliche Bereitstellung sicherstellen? Beim Großhändler nur, wenn er diese tatsächlich in Verkehr gebrachte Spezialität vertreibt
    (`vertreibt`); ist die Spezialität nicht in Verkehr, trifft den Inhaber nach dem Satz nichts Bestimmtes (`offen`).
    * @key p57a/abs1 -/
def versorgungspflicht (a : Anbieter) (inVerkehr vertreibt : Bool) : Wertung :=
  match a with
  | .inhaber => if inVerkehr then .ja else .offen
  | .grosshaendler => if inVerkehr && vertreibt then .ja else .offen
  | .anderer => .offen

/-- Verbraucher beliefert der Großhandel nicht; an Apotheken darf er (außer radioaktive Ware ohne Bewilligung). -/
theorem amg_grosshandel_nicht_an_verbraucher :
    belieferung .verbraucher (.gewoehnlich false) false false = .verboten ∧ belieferung .verbraucher (.gewoehnlich false) false true = .offen ∧
    belieferung .apotheke (.gewoehnlich true) false false = .erlaubt ∧ belieferung .drogistBefugt (.gewoehnlich false) false false = .erlaubt ∧
    belieferung .drogistBefugt (.gewoehnlich true) false false = .offen ∧ belieferung .drogistBefugt .suchtmittel false false = .offen ∧
    belieferung .tierarzt (.gewoehnlich true) false false = .erlaubt ∧ belieferung .grosshaendler .suchtmittel false false = .erlaubt ∧
    belieferung .bundesheer .pruefarzneimittel false false = .erlaubt ∧ belieferung .pruefer .pruefarzneimittel false false = .erlaubt ∧
    belieferung .apotheke .gewebeNachGSG false false = .offen := by
  decide

/-- Radioaktive Arzneimittel gehen nur an Bewilligungsinhaber, auch nicht ohne Weiteres an Apotheken. -/
theorem amg_radioaktive_nur_strahlenschutz :
    belieferung .apotheke .radioaktiv false false = .verboten ∧ belieferung .apotheke .radioaktiv true false = .erlaubt ∧
    belieferung .krankenanstaltOhneApotheke .radioaktiv true false = .erlaubt ∧ belieferung .verbraucher .radioaktiv false true = .offen := by
  decide

/-- Jede Ziffer und jeder Absatz mit ihren Bedingungen: Hersteller, Körperschaften nach Zweck, Grundversorger, Behörden nach Bedarf, Notarzt nur für Suchtmittel, Suchthilfe nur ohne Suchtmittel,
    Blut an Krankenanstalten, Handwerk nur mit freien Mitteln, Zahnbehandler nur rezeptfreie Dentalmittel, Gase und Prüfarzneimittel. -/
theorem amg_grosshandel_beispiele :
    belieferung (.hersteller true false) (.gewoehnlich true) false false = .erlaubt ∧ belieferung (.hersteller false true) (.gewoehnlich true) false false = .erlaubt ∧
    belieferung (.hersteller false false) (.gewoehnlich true) false false = .verboten ∧
    belieferung (.gebietskoerperschaft .impfungOderSeuche) (.gewoehnlich true) false false = .erlaubt ∧
    belieferung (.gebietskoerperschaft .katastrophenhilfeAusland) (.gewoehnlich true) false false = .erlaubt ∧
    belieferung (.gebietskoerperschaft .versorgungInKrise) (.gewoehnlich true) false false = .erlaubt ∧
    belieferung (.gebietskoerperschaft .tierschutz) (.gewoehnlich true) false false = .erlaubt ∧
    belieferung (.gebietskoerperschaft .anderer) (.gewoehnlich true) false false = .verboten ∧
    belieferung (.grundversorger true) (.gewoehnlich true) false false = .erlaubt ∧ belieferung (.grundversorger false) (.gewoehnlich true) false false = .verboten ∧
    belieferung (.innenministerium true) (.gewoehnlich true) false false = .erlaubt ∧ belieferung (.innenministerium false) (.gewoehnlich true) false false = .verboten ∧
    belieferung (.vollzug false) (.gewoehnlich true) false false = .verboten ∧ belieferung (.wissenschaft true) (.gewoehnlich true) false false = .erlaubt ∧
    belieferung .notarztdienst .suchtmittel false false = .erlaubt ∧ belieferung .notarztdienst (.gewoehnlich true) false false = .verboten ∧
    belieferung .suchthilfe (.gewoehnlich true) false false = .erlaubt ∧ belieferung .suchthilfe .suchtmittel false false = .verboten ∧
    belieferung .krankenanstaltOhneApotheke .blutOderNativesGewebe false false = .erlaubt ∧ belieferung .krankenanstaltOhneApotheke (.gewoehnlich false) false false = .verboten ∧
    belieferung .krankenanstaltOhneApotheke .medizinischesGas false false = .erlaubt ∧ belieferung .krankenanstaltOhneApotheke .pruefarzneimittel false false = .erlaubt ∧
    belieferung .gasGewerbe .medizinischesGas false false = .erlaubt ∧ belieferung .gasGewerbe (.gewoehnlich false) false false = .verboten ∧
    belieferung (.handwerk true) (.gewoehnlich false) false false = .erlaubt ∧ belieferung (.handwerk true) (.gewoehnlich true) false false = .verboten ∧
    belieferung (.handwerk false) (.gewoehnlich false) false false = .verboten ∧ belieferung .zahnbehandler (.dental false true) false false = .erlaubt ∧
    belieferung .zahnbehandler (.dental true true) false false = .verboten ∧ belieferung .zahnbehandler (.dental false false) false false = .verboten := by
  decide

/-- Rettungsdienste und Versorgungspflicht. -/
theorem amg_versorgung_und_rettung :
    rettungsdienstBezug true true = .ja ∧ rettungsdienstBezug false true = .offen ∧ rettungsdienstBezug true false = .offen ∧
    versorgungspflicht .inhaber true false = .ja ∧ versorgungspflicht .inhaber false true = .offen ∧ versorgungspflicht .grosshaendler true true = .ja ∧
    versorgungspflicht .grosshaendler true false = .offen ∧ versorgungspflicht .grosshaendler false true = .offen ∧ versorgungspflicht .anderer true true = .offen := by
  decide

end AustrianLawLean.AMG.Grosshandel
