import AustrianLawLean.NO.NotariatsaktVollmacht
import AustrianLawLean.AussStrG.Nachlasssicherung

/-!
# Notare: Wer bekommt Ausfertigungen, Abschriften, Beurkundungen und Einsicht (§§ 91 bis 93, 95 bis 97, 102 Abs 4 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 91 (`NOR40097921`), § 92 (`NOR40072200`), § 93 (`NOR40114717`, vom 1. 7. 2007 bis 31. 12. 2009 `NOR40072201`), § 95 (`NOR40015749`), § 96 (`NOR40279844`, vom 1. 1. 2017 bis 31. 7. 2026 `NOR40173225`, vom 1. 1. 2006 bis 31. 12. 2016 `NOR40072202`), § 97 (`NOR40072203`), § 102 (`NOR40072205`), § 189 Abs 22 (`NOR40280325`)

Zitate:
* **§ 91 NO:**
  * § 91 Abs 1 Satz 1: „So lange ein Notar seine Acten selbst verwahrt, steht nur ihm das Recht zu, Ausfertigungen, Beurkundungen und Abschriften aus denselben zu ertheilen.“
  * § 91 Abs 1 Satz 2: „In den Fällen des § 146 steht dieses Recht dem Übernehmer (§ 146 Abs. 1) zu.“
  * § 91 Abs 2 Satz 1: „Inwieferne hiervon im Falle von Verzögerungen und Substitutionen eine Ausnahme eintritt, ist in den §§.“
  * § 91 Abs 2 Satz 2: „103 und 123 bestimmt.“
  * § 91 Abs 2 Satz 3: „Ertheilt in einem solchen Falle ein anderer Notar eine Ausfertigung oder eine Beurkundung, so muß in derselben der erhaltene amtliche Auftrag angeführt werden.“
* **§ 92 NO:**
  * § 92 Satz 1: „Von Notariatsakten werden Ausfertigungen sowie beglaubigte oder einfache Abschriften beziehungsweise Ausdrucke erteilt.“
  * § 92 Satz 2: „Diese können auf Papier oder in elektronischer Form erstellt werden.“
  * § 92 Satz 3: „Dass die Urkunde eine Ausfertigung oder bloß eine Abschrift oder ein Ausdruck ist, muss durch eine Beifügung zu derselben ersichtlich gemacht sein.“
* **§ 93 NO:**
  * § 93 Abs 1 Satz 1: „Ausfertigungen von Notariatsakten dürfen, soferne im Notariatsakt nicht anderes bedungen oder im Gesetz nicht anderes vorgesehen ist, nur den an der Errichtung der Urkunde beteiligten Parteien und den von diesen Berechtigten – auch wiederholt – hinausgegeben werden.“
  * § 93 Abs 1 Satz 2: „Dabei sind die Bestimmungen des § 69a Abs. 4 zu berücksichtigen.“
  * § 93 Abs 2 Satz 1: „Wurde die Zahl der Ausfertigungen im Sinn des Abs. 1 beschränkt, so darf der Notar nur dann zusätzliche Ausfertigungen hinausgeben, wenn“
  * § 93 Abs 2 Z 1: „die an dem Notariatsakt Beteiligten ihre Zustimmung geben,“
  * § 93 Abs 2 Z 2: „die die Ausfertigung verlangende Person die ihr früher erteilte Ausfertigung wegen eines Gebrechens dem Notar zurückstellt oder nachweist, dass die ihr ausgefolgte Ausfertigung wegen Verlustes kraftlos erklärt wurde, oder“
  * § 93 Abs 2 Z 3: „der Notar durch gerichtlichen Auftrag hiezu angewiesen wird.“
  * § 93 Abs 3: „Ein Auftrag nach Abs. 2 Z 3 kann nur dann erlassen werden, wenn der Gesuchsteller hinreichend glaubhaft macht, daß er einer weiteren Ausfertigung bedürfe, und wenn zugleich ein begründetes Bedenken nicht vorhanden ist.“
  * § 93 Abs 4 Satz 1: „Das Gesuch ist bei dem Gerichtshofe erster Instanz, in dessen Sprengel der Notar seinen Amtssitz hat, anzubringen und mittelst Bescheides zu erledigen.“
  * § 93 Abs 4 Satz 2: „Im Falle der Bewilligung sind die an dem Acte Betheiligten zu verständigen.“
  * § 93 Abs 4 Satz 3: „Gegen die Bewilligung findet der Recurs nicht statt.“
* **§ 95 NO:**
  * § 95 Abs 1: „Beglaubigte Abschriften von Notariatsacten können, wenn bei der Aufnahme nichts Anderes bedungen wurde, den im eigenen Namen daran Betheiligten, deren gesetzlichen Vertretern, Bevollmächtigten und Rechtsnachfolgern auch auf ihr einseitiges Verlangen und wiederholt ertheilt werden.“
  * § 95 Abs 2: „Das Gleiche gilt in Ansehung dieser Personen für die Ertheilung von einfachen Abschriften und die Gewährung der Einsichtnahme.“
  * § 95 Abs 3 Satz 1: „Dritten Personen darf die Einsichtnahme, sowie die Erhebung von einfachen oder beglaubigten Abschriften nur mit Zustimmung derjenigen Interessenten, welche selbst die Einsicht oder Abschriftnahme begehren könnten, außerdem aber dann ertheilt werden, wenn sie ein rechtliches Interesse an der Sache darthun, und zugleich ein Bedenken gegen die Bewilligung nicht besteht.“
  * § 95 Abs 3 Satz 2: „Verweigert der Notar wegen eines solchen Bedenkens die Einsicht oder Abschriftnahme, so kann die Partei die Beschwerde an die Notariatskammer ergreifen.“
* **§ 96 NO:**
  * § 96 Abs 1: „Von Notariatsakten, die letztwillige Anordnungen enthalten, können Ausfertigungen sowie beglaubigte und einfache Abschriften, von den über letztwillige Anordnungen aufgenommenen Protokollen können Beurkundungen sowie beglaubigte und einfache Abschriften erteilt werden.“
  * § 96 Abs 2 Satz 1: „Die im ersten Absatz genannten Ausfertigungen, Beurkundungen und Abschriften dürfen erteilt werden,“
  * § 96 Abs 2 lit a: „bei Lebzeiten des letztwillig Verfügenden nur an ihn oder an seinen mit einer gemäß § 69 beglaubigten, auf dieses Geschäft lautenden Vollmacht versehenen Machthaber;“
  * § 96 Abs 2 lit b: „nach dem Tode des letztwillig Verfügenden erst dann, wenn die letztwillige Anordnung durch den Gerichtskommissär übernommen worden ist; der Tag der Übernahme der letztwilligen Anordnung ist auf der Ausfertigung, Beurkundung oder Abschrift anzumerken.“
* **§ 97 NO:**
  * § 97 Abs 1 Satz 1: „Beurkundungen der in §§.“
  * § 97 Abs 1 Satz 2: „81-89a bezeichneten Art hat der Notar auch wiederholt und allen jenen Personen, welche ein rechtliches Interesse an der Sache darthun, hinauszugeben.“
  * § 97 Abs 1 Satz 3: „Eben diesen Personen sind auf Verlangen auch beglaubigte Abschriften des aus Anlaß der Beurkundung aufgenommenen Protokolles auf Papier oder in elektronischer Form zu ertheilen.“
  * § 97 Abs 2: „Gegen die Verweigerung der Hinausgabe einer solchen Beurkundung oder Abschrift ist die Beschwerde an die Notariatskammer zulässig.“
* **§ 189 NO:**
  * § 189 Abs 22: „Die Gültigkeit der vor dem 1. August 2026 nach diesen Bestimmungen errichteten und bei einem Notar hinterlegten letztwilligen Anordnungen bleiben von den Änderungen unberührt.“
* **§ 102 NO:**
  * § 102 Abs 4: „Zeugnisse über das Vorhandensein eines Notariatsactes hat der Notar Denjenigen zu ertheilen, welche berechtigt sind, eine beglaubigte Abschrift eines solchen zu erheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (Rechtssätze und Entscheidungstexte): Rechtssätze unter ‚NO §91‘ bis ‚§97‘ und ‚§102‘ 0 Treffer. Suche nach dem Wortlaut: ‚§ 96 UND Notariatsordnung‘ 0, ‚Ausfertigung § 93‘ 0, ‚weitere Ausfertigung‘ 0, ‚Notar UND zweite Ausfertigung‘ 1 (1Ob876/47, zum Fall nichts), ‚§ 95 … Einsicht‘ 1 (5Ob116/00w, zum GBG), ‚letztwillige Anordnung Einsicht‘ 1 (6Ob129/05x, zur Testierfähigkeit). VwGH (nur Rechtssätze) ‚Notariatsordnung Ausfertigung Abschrift‘ 0, VfGH 0, BVwG ‚Notariatsordnung Ausfertigung‘ 6 (keine zu §§ 91 bis 103).

Eine Entscheidung zur Auslegung der §§ 91 bis 97 wurde nicht gefunden.

## Spannungen

**Wortlautfragen:**
* § 96 Abs 2 lit b lässt nach dem Tod Ausfertigungen, Beurkundungen und Abschriften erst nach der Übernahme durch den Gerichtskommissär zu und sagt nicht, wem. Für Abschriften und Einsicht in einen Notariatsakt nennt § 95 Abs 1 und 2 die Rechtsnachfolger, und § 95 Abs 3 schließt Dritte ohne Zustimmung und ohne rechtliches Interesse aus; so rechnet das Modell. Wer Rechtsnachfolger ist (etwa ein Erbe vor der Einantwortung), ist Eingabe. Für Ausfertigungen, für Beurkundungen und Abschriften aus Protokollen und übergebenen Anordnungen und für alle übrigen Personen bleibt es offen (`Herausgabe.testament96NachUebernahme`). Daneben stellt der Gerichtskommissär nach § 152 Abs 2 AußStrG den Parteien und den gesetzlichen Erben unbeglaubigte Abschriften zu (`AussStrG.Nachlasssicherung.abschriftZuzustellen`); am Anspruch gegen den Notar ändert das nichts.
* § 96 nennt die Einsicht nicht. Zu Lebzeiten bekommt Einsicht, wer verfügt hat, und der Machthaber mit Spezialvollmacht (§ 95 Abs 2). Ob die übrigen in § 95 Abs 2 Genannten (andere Beteiligte, Vertreter, Rechtsnachfolger) Einsicht bekommen, obwohl § 96 Abs 2 lit a ihnen keine Abschrift gibt, und ob Dritte mit rechtlichem Interesse nach § 95 Abs 3 Einsicht nehmen dürfen, ist offen (`Herausgabe.einsichtTestament`).
* § 93 Abs 1 erlaubt Ausfertigungen ‚auch wiederholt‘, Abs 2 verlangt bei beschränkter Zahl für zusätzliche Ausfertigungen eine von drei Voraussetzungen. Bis 31. 12. 2009 galten die Voraussetzungen für jede wiederholte Ausfertigung.

## Befunde

* **Ausfertigung ist enger als Abschrift:** Eine Ausfertigung bekommen ohne andere Vereinbarung nur die an der Errichtung beteiligten Parteien und die von ihnen Berechtigten; Rechtsnachfolger nennt erst § 95 für die Abschriften (`no_herausgabe_beispiele`).
* **Testament zu Lebzeiten:** Kopien bekommt nur, wer verfügt hat, oder der Machthaber mit beglaubigter Spezialvollmacht; ein rechtliches Interesse eines Angehörigen ändert das nicht (`no_testament_herausgabe_beispiele`).
* **Zwei Abreden:** Was im Akt über Ausfertigungen vereinbart ist, sperrt nicht die Abschriften, und was bei der Aufnahme über Abschriften und Einsicht bedungen wurde, sperrt nicht die Ausfertigung (`no_abreden_getrennt`).

## Annahmen

* Die Stellung der Person (Partei, Berechtigter, Vertreter, Rechtsnachfolger, Verfügender) ist Eingabe; wie sie festgestellt wird, sagt § 93 bis 96 nicht.
* Abweichende Vereinbarungen im Akt oder Vorschriften anderer Gesetze über Ausfertigungen (§ 93 Abs 1) und Abreden bei der Aufnahme über Abschriften und Einsicht (§ 95 Abs 1) sind getrennte Eingaben.
* § 189 Abs 22 lässt die Gültigkeit der vor dem 1. 8. 2026 hinterlegten Anordnungen unberührt, sagt aber nichts über Abschriften; § 96 Abs 1 nennt ab dann die übergebenen schriftlichen Anordnungen nicht mehr, und das Modell antwortet für sie ab diesem Tag auch der verfügenden Person `nichtGeregelt`.

## Nicht modelliert

* @nicht-modelliert p93/t1/satz1: Bloßes Satzfragment der Paragraphenbezeichnung.
* @nicht-modelliert p97/abs1/satz1: Satzfragment vor dem Verweis auf die §§ 81 bis 89a, in Satz 2 enthalten.
* @nicht-modelliert p91/abs2/satz2: Nennt nur die §§ 103 und 123 als Ausnahmen.
* @nicht-modelliert p92/t1/satz1: Nennt die Arten der Schriftstücke, ohne Voraussetzung und Folge.
* @nicht-modelliert p92/t1/satz2: Papier und elektronische Form sind beide zulässig; das Modell unterscheidet sie nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91 bis 97, 102 Abs 4 NO (Ausfertigungen, Abschriften, Beurkundungen, Einsicht, letztwillige Anordnungen) | `no_herausgabe_beispiele`, `no_testament_herausgabe_beispiele`, `no_abreden_getrennt`, `no_herausgabe_tabelle_lebend`, `no_herausgabe_tabelle_nach_uebernahme`, `no_weitere_ausfertigung_beispiele`, `no_erteilen_beispiele`, `no_herausgabe_fassungen_beispiele`

namespace AustrianLawLean.NO.Herausgabe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.NO.NotariatsaktVollmacht (herausgabe69a Herausgabe69a)

/-! ## § 91: Wer erteilt -/

/-- Wer erteilt. -/
inductive Erteiler where
  /-- Der Notar, der seine Akten selbst verwahrt. -/
  | verwahrenderNotar
  /-- Der Übernehmer nach § 146 Abs 1. -/
  | uebernehmer146
  /-- Ein anderer Notar in den Fällen der §§ 103 und 123 (Verzögerung, Substitution) mit amtlichem Auftrag. -/
  | andererNotarMitAuftrag
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 91:** Darf diese Stelle Ausfertigungen, Beurkundungen und Abschriften erteilen? Das Recht steht ‚nur‘ dem verwahrenden Notar, dem
    Übernehmer und in den Ausnahmefällen einem anderen Notar zu. Fassung `NOR40097921` ab 1. 7. 2008.
    * @key p91/abs1/satz1
    * @key p91/abs1/satz2
    * @key p91/abs2/satz1 -/
def erteiltRichtig91 (stichtag : Datum) (verwahrtSelbst : Bool) (e : Erteiler) : Option Ausgang :=
  abFassung ⟨2008, 7, 1⟩ stichtag
    (match e with
     | .verwahrenderNotar => if verwahrtSelbst then .besteht else .ausgeschlossen
     | .uebernehmer146 => .besteht
     | .andererNotarMitAuftrag => .besteht
     | .sonstiger => .ausgeschlossen)

/-- **§ 91 Abs 2 Satz 3:** Erteilt ein anderer Notar eine Ausfertigung oder Beurkundung, muss der amtliche Auftrag angeführt werden.
    * @key p91/abs2/satz3 -/
def auftragAnfuehren91 (stichtag : Datum) (e : Erteiler) (angefuehrt : Bool) : Option Bool :=
  abFassung ⟨2008, 7, 1⟩ stichtag (e != .andererNotarMitAuftrag || angefuehrt)

/-! ## § 92: Kennzeichnung -/

/-- Was das Schriftstück ist. -/
inductive Art92 where
  | ausfertigung
  | abschrift
  | ausdruck
  deriving DecidableEq, Repr

/-- **§ 92:** Der Zusatz muss ersichtlich machen, was das Stück ist. Papier oder elektronische Form sind zulässig. Fassung ab
    1. 7. 2007.
    * @key p92/t1/satz3 -/
def kennzeichnungRichtig92 (stichtag : Datum) (tatsaechlich : Art92) (vermerk : Option Art92) : Option Bool :=
  abFassung ⟨2007, 7, 1⟩ stichtag (vermerk == some tatsaechlich)

/-! ## §§ 93, 95 bis 97, 102 Abs 4: Wer bekommt was -/

/-- Die Urkunde, um die es geht. -/
inductive Urkunde where
  /-- Notariatsakt ohne letztwillige Anordnung. -/
  | notariatsakt
  /-- Notariatsakt mit letztwilliger Anordnung. -/
  | notariatsaktLetztwillig
  /-- Protokoll über eine letztwillige Anordnung. -/
  | protokollLetztwillig
  /-- Dem Notar übergebene schriftliche letztwillige Anordnung (in § 96 bis 31. 7. 2026 genannt). -/
  | uebergebeneLetztwillige
  /-- Beurkundung nach §§ 81 bis 89a. -/
  | beurkundung81bis89a
  /-- Protokoll, das aus Anlass einer solchen Beurkundung aufgenommen wurde. -/
  | protokollZurBeurkundung
  deriving DecidableEq, Repr

/-- Was verlangt wird. -/
inductive Stueck where
  | ausfertigung
  | beglaubigteAbschrift
  | einfacheAbschrift
  | einsicht
  | beurkundung
  /-- Zeugnis über das Vorhandensein eines Notariatsakts (§ 102 Abs 4). -/
  | zeugnisVorhandensein
  deriving DecidableEq, Repr

/-- Wer verlangt. -/
structure Verlangend where
  /-- An der Errichtung der Urkunde beteiligte Partei (§ 93 Abs 1). -/
  errichtungspartei : Bool
  /-- Von einer solchen Partei berechtigt. -/
  vonParteiBerechtigt : Bool
  /-- Im eigenen Namen beteiligt (§ 95 Abs 1). -/
  imEigenenNamenBeteiligt : Bool
  /-- Gesetzlicher Vertreter oder Bevollmächtigter einer im eigenen Namen beteiligten Person. -/
  vertreter : Bool
  /-- Rechtsnachfolger einer im eigenen Namen beteiligten Person; wer das ist (etwa ein Erbe vor der Einantwortung), ist Eingabe. -/
  rechtsnachfolger : Wertung
  /-- Die Person hat verfügt (letztwillige Anordnung). -/
  verfuegend : Bool
  /-- Machthaber der verfügenden Person mit nach § 69 beglaubigter, auf dieses Geschäft lautender Vollmacht. -/
  machthaberMitSpezialvollmacht : Bool
  /-- Alle Interessenten, die selbst Einsicht oder Abschrift begehren könnten, stimmen zu. -/
  interessentenStimmenZu : Bool
  rechtlichesInteresse : Wertung
  /-- Ein Bedenken gegen die Bewilligung besteht. -/
  bedenken : Wertung
  deriving DecidableEq, Repr

/-- Die Lage der Urkunde. -/
structure Lage93 where
  /-- Im Akt oder in einem anderen Gesetz ist über Ausfertigungen Abweichendes bestimmt und lässt diese Person nicht zu (§ 93 Abs 1). -/
  ausfertigungAbredeSchliesstAus : Bool
  /-- Es lässt diese Person zu (§ 93 Abs 1). -/
  ausfertigungAbredeLaesstZu : Bool
  /-- Bei der Aufnahme wurde über Abschriften und Einsicht anderes bedungen, das diese Person ausschließt (§ 95 Abs 1 und 2). -/
  abschriftAbredeSchliesstAus : Bool
  /-- Eine in der Urkunde verlangte Vollmacht ist noch nicht in der Form des § 69a eingelangt. -/
  vollmachtFehlt69a : Bool
  /-- Die verfügende Person ist gestorben. -/
  verstorben : Bool
  /-- Der Gerichtskommissär hat die letztwillige Anordnung übernommen. -/
  vomGerichtskommissaerUebernommen : Bool
  deriving DecidableEq, Repr

/-- Gehört die Person zum Kreis des § 95 Abs 1 (Beteiligte, deren Vertreter, Bevollmächtigte, Rechtsnachfolger)? -/
def Verlangend.imKreis95 (p : Verlangend) : Wertung :=
  if p.imEigenenNamenBeteiligt || p.vertreter then .ja else p.rechtsnachfolger

/-- § 95 Abs 3: Einsicht oder Abschrift für Dritte. -/
def dritte95 (p : Verlangend) : Ausgang :=
  if p.interessentenStimmenZu then .besteht
  else
    match Wertung.und p.rechtlichesInteresse (Wertung.nicht p.bedenken) with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Kreis des § 95 Abs 1 und 2: Abschriften und Einsicht, außer es wurde anderes bedungen. -/
def kreis95 (l : Lage93) : Ausgang := if l.abschriftAbredeSchliesstAus then .ausgeschlossen else .besteht

/-- **§ 95:** Beglaubigte und einfache Abschriften und Einsicht. Ist offen, ob die Person Rechtsnachfolger ist, steht das Ergebnis nur fest,
    wenn beide Wege dasselbe ergeben. -/
def abschrift95 (l : Lage93) (p : Verlangend) : Ausgang :=
  match p.imKreis95 with
  | .ja => kreis95 l
  | .nein => dritte95 p
  | .offen => if kreis95 l = dritte95 p then kreis95 l else .offen

/-- **§ 93 Abs 1:** Ausfertigung; ‚nur‘ an beteiligte Parteien und die von ihnen Berechtigten, soweit nichts anderes bestimmt ist. -/
def ausfertigung93 (l : Lage93) (p : Verlangend) : Ausgang :=
  if l.ausfertigungAbredeSchliesstAus then .ausgeschlossen
  else if l.ausfertigungAbredeLaesstZu || p.errichtungspartei || p.vonParteiBerechtigt then .besteht
  else .ausgeschlossen

/-- Ein Dritter ohne Beziehung zur Urkunde, ohne Zustimmung der Interessenten und ohne Interesse oder mit Bedenken. -/
def fremdOhneZugangFeststehend (p : Verlangend) : Bool :=
  !p.errichtungspartei && !p.vonParteiBerechtigt && !p.imEigenenNamenBeteiligt && !p.vertreter && p.rechtsnachfolger == .nein &&
  !p.verfuegend && !p.machthaberMitSpezialvollmacht && !p.interessentenStimmenZu &&
  (p.rechtlichesInteresse == .nein || p.bedenken == .ja)

/-- **§ 96 Abs 2 lit b mit § 95:** Nach der Übernahme durch den Gerichtskommissär. § 96 setzt nur die zeitliche Schranke. Für einen
    Notariatsakt (`notariatsakt`) schließt § 93 Abs 1 oder § 95 Abs 3 Dritte ohne Zustimmung und ohne Interesse aus, und bei
    Abschriften (`abschrift`) nennt § 95 Abs 1 die Rechtsnachfolger. Im Übrigen offen. -/
def testament96NachUebernahme (notariatsakt abschrift : Bool) (l : Lage93) (p : Verlangend) : Ausgang :=
  if notariatsakt && fremdOhneZugangFeststehend p then .ausgeschlossen
  else if notariatsakt && abschrift && p.rechtsnachfolger == .ja then kreis95 l
  else .offen

/-- **§ 96 Abs 2:** Kopien (Ausfertigung, Beurkundung, Abschrift) einer letztwilligen Anordnung. -/
def testament96 (notariatsakt abschrift : Bool) (l : Lage93) (p : Verlangend) : Ausgang :=
  if !l.verstorben then
    if p.verfuegend || p.machthaberMitSpezialvollmacht then .besteht else .ausgeschlossen
  else if l.vomGerichtskommissaerUebernommen then testament96NachUebernahme notariatsakt abschrift l p
  else .ausgeschlossen

/-- Einsicht in einen Notariatsakt mit letztwilliger Anordnung: § 96 nennt sie nicht. Zu Lebzeiten bekommen sie die verfügende Person und
    der Machthaber mit Spezialvollmacht (§ 95 Abs 2); Dritte ohne Zustimmung und ohne Interesse nicht (§ 95 Abs 3); für den übrigen Kreis
    des § 95 Abs 2 (dem § 96 Abs 2 lit a keine Abschrift gibt) und für Dritte mit Interesse ist sie offen. Nach dem Tod setzt § 96 keine Schranke für die Einsicht; Fremde bleiben ausgeschlossen und
    Rechtsnachfolger haben sie nach § 95 Abs 2, sobald der Gerichtskommissär übernommen hat, davor offen. -/
def einsichtTestament (l : Lage93) (p : Verlangend) : Ausgang :=
  if !l.verstorben then
    if p.verfuegend || p.machthaberMitSpezialvollmacht then .besteht
    else if p.interessentenStimmenZu then .besteht
    else match p.imKreis95 with
      | .nein => if p.rechtlichesInteresse == .nein || p.bedenken == .ja then .ausgeschlossen else .offen
      | _ => .offen
  else if fremdOhneZugangFeststehend p then .ausgeschlossen
  else if l.vomGerichtskommissaerUebernommen && p.rechtsnachfolger == .ja then kreis95 l
  else .offen

/-- Ab wann die gelesene Fassung für dieses Stück gilt. -/
def fassungAb (u : Urkunde) (s : Stueck) : Datum :=
  match u, s with
  | .notariatsakt, .ausfertigung => ⟨2007, 7, 1⟩
  | .notariatsakt, .zeugnisVorhandensein => ⟨2007, 7, 1⟩
  | .notariatsakt, _ => ⟨1989, 8, 1⟩
  | .beurkundung81bis89a, _ => ⟨2007, 7, 1⟩
  | .protokollZurBeurkundung, _ => ⟨2007, 7, 1⟩
  | _, _ => ⟨2006, 1, 1⟩

/-- **§§ 93, 95 bis 97, 102 Abs 4: Wer darf was bekommen.** `besteht` heißt, dass das Gesetz die Herausgabe an diese Person vorsieht
    oder zulässt (die §§ 95 bis 97 verwenden ‚können‘ und ‚dürfen‘, § 97 Abs 1 ‚hat‘). `nichtGeregelt`, wo für die Urkunde dieses Stück
    nicht genannt ist.
    * @key p93/t1/satz2
    * @key p93/t1/satz3
    * @key p95/abs1
    * @key p95/abs2
    * @key p95/abs3/satz1
    * @key p96/abs1
    * @key p96/abs2/satz1
    * @key p96/abs2/lita
    * @key p96/abs2/litb
    * @key p97/abs1/satz2
    * @key p97/abs1/satz3
    * @key p102/abs4 -/
def herausgabe (stichtag : Datum) (u : Urkunde) (s : Stueck) (l : Lage93) (p : Verlangend) : Option Ausgang :=
  abFassung (fassungAb u s) stichtag
    (match u, s with
     | .notariatsakt, .ausfertigung =>
       if l.vollmachtFehlt69a then .ausgeschlossen else ausfertigung93 l p
     | .notariatsakt, .beglaubigteAbschrift =>
       if l.vollmachtFehlt69a then .ausgeschlossen else abschrift95 l p
     | .notariatsakt, .zeugnisVorhandensein =>
       if l.vollmachtFehlt69a then .ausgeschlossen else abschrift95 l p
     | .notariatsakt, .einfacheAbschrift => abschrift95 l p
     | .notariatsakt, .einsicht => abschrift95 l p
     | .notariatsakt, .beurkundung => .nichtGeregelt
     | .notariatsaktLetztwillig, .ausfertigung =>
       if l.vollmachtFehlt69a then .ausgeschlossen else testament96 true false l p
     | .notariatsaktLetztwillig, .beglaubigteAbschrift =>
       if l.vollmachtFehlt69a then .ausgeschlossen else testament96 true true l p
     | .notariatsaktLetztwillig, .zeugnisVorhandensein =>
       if l.vollmachtFehlt69a then .ausgeschlossen else testament96 true true l p
     | .notariatsaktLetztwillig, .einfacheAbschrift => testament96 true true l p
     | .notariatsaktLetztwillig, .einsicht => einsichtTestament l p
     | .notariatsaktLetztwillig, .beurkundung => .nichtGeregelt
     | .protokollLetztwillig, .beurkundung => testament96 false false l p
     | .protokollLetztwillig, .beglaubigteAbschrift => testament96 false true l p
     | .protokollLetztwillig, .einfacheAbschrift => testament96 false true l p
     | .protokollLetztwillig, _ => .nichtGeregelt
     | .uebergebeneLetztwillige, .beurkundung => if Datum.lt stichtag ⟨2026, 8, 1⟩ then testament96 false false l p else .nichtGeregelt
     | .uebergebeneLetztwillige, .beglaubigteAbschrift =>
       if Datum.lt stichtag ⟨2026, 8, 1⟩ then testament96 false true l p else .nichtGeregelt
     | .uebergebeneLetztwillige, .einfacheAbschrift =>
       if Datum.lt stichtag ⟨2026, 8, 1⟩ then testament96 false true l p else .nichtGeregelt
     | .uebergebeneLetztwillige, _ => .nichtGeregelt
     | .beurkundung81bis89a, .beurkundung =>
       match p.rechtlichesInteresse with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen
     | .protokollZurBeurkundung, .beglaubigteAbschrift =>
       match p.rechtlichesInteresse with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen
     | .beurkundung81bis89a, _ => .nichtGeregelt
     | .protokollZurBeurkundung, _ => .nichtGeregelt)

/-- **§ 96 Abs 2 lit b:** Auf Ausfertigung, Beurkundung oder Abschrift ist der Tag der Übernahme anzumerken.
    * @key p96/abs2/litb -/
def uebernahmeTagAnmerken96 (stichtag : Datum) (verstorben angemerkt : Bool) : Option Bool :=
  abFassung ⟨2006, 1, 1⟩ stichtag (!verstorben || angemerkt)

/-- **§ 97 Abs 2:** Gegen die Verweigerung der Beurkundung oder Abschrift ist die Beschwerde an die Notariatskammer zulässig.
    * @key p97/abs2 -/
def beschwerde97 (stichtag : Datum) (u : Urkunde) (verweigert : Bool) : Option Ausgang :=
  abFassung ⟨2007, 7, 1⟩ stichtag
    (if (u == .beurkundung81bis89a || u == .protokollZurBeurkundung) && verweigert then .besteht else .nichtGeregelt)

/-- **§ 95 Abs 3 Satz 2:** Verweigert der Notar Einsicht oder Abschrift wegen eines Bedenkens, ist die Beschwerde an die Notariatskammer
    möglich.
    * @key p95/abs3/satz2 -/
def beschwerde95 (stichtag : Datum) (verweigertWegenBedenken : Bool) : Option Ausgang :=
  abFassung ⟨1989, 8, 1⟩ stichtag (if verweigertWegenBedenken then .besteht else .nichtGeregelt)

/-! ## § 93 Abs 2 bis 4: Weitere Ausfertigungen -/

/-- Die Gründe des § 93 Abs 2. -/
structure Grund93 where
  zustimmungDerBeteiligten : Bool
  /-- Frühere Ausfertigung wegen eines Gebrechens zurückgestellt oder wegen Verlustes kraftlos erklärt nachgewiesen. -/
  zurueckgestelltOderKraftlos : Bool
  gerichtlicherAuftrag : Bool
  deriving DecidableEq, Repr

/-- **§ 93 Abs 2:** Darf der Notar eine zusätzliche Ausfertigung hinausgeben? Ab 1. 1. 2010 braucht es einen Grund nur, wenn die Zahl
    der Ausfertigungen beschränkt wurde; vom 1. 7. 2007 bis 31. 12. 2009 für jede wiederholte Ausfertigung. Kommt zum Kreis des Abs 1
    hinzu.
    * @key p93/abs2/satz1
    * @key p93/abs2/z1
    * @key p93/abs2/z2
    * @key p93/abs2/z3 -/
def weitereAusfertigung93 (stichtag : Datum) (zahlBeschraenkt : Bool) (g : Grund93) : Option Ausgang :=
  abFassung ⟨2007, 7, 1⟩ stichtag
    (if Datum.lt stichtag ⟨2010, 1, 1⟩ || zahlBeschraenkt then
       if g.zustimmungDerBeteiligten || g.zurueckgestelltOderKraftlos || g.gerichtlicherAuftrag then .besteht else .ausgeschlossen
     else .besteht)

/-- **§ 93 Abs 3:** Kann das Gericht den Auftrag erlassen? Nur bei hinreichender Glaubhaftmachung des Bedarfs und ohne begründetes
    Bedenken.
    * @key p93/abs3 -/
def auftragZulaessig93 (stichtag : Datum) (bedarfGlaubhaft bedenken : Wertung) : Option Wertung :=
  abFassung ⟨2007, 7, 1⟩ stichtag (Wertung.und bedarfGlaubhaft (Wertung.nicht bedenken))

/-- **§ 93 Abs 4 Satz 1:** Das Gesuch ist beim Gerichtshof erster Instanz anzubringen, in dessen Sprengel der Notar seinen Amtssitz hat.
    * @key p93/abs4/satz1 -/
def ortRichtig93 (stichtag : Datum) (beimGerichtshofAmAmtssitz : Bool) : Option Bool :=
  abFassung ⟨2007, 7, 1⟩ stichtag beimGerichtshofAmAmtssitz

/-- **§ 93 Abs 4 Satz 1:** Ist das Gesuch erledigt, dann mit Bescheid; ein noch unerledigtes Gesuch verletzt nichts.
    * @key p93/abs4/satz1 -/
def erledigungRichtig93 (stichtag : Datum) (erledigt mitBescheid : Bool) : Option Bool :=
  abFassung ⟨2007, 7, 1⟩ stichtag (!erledigt || mitBescheid)

/-- **§ 93 Abs 4 Satz 2 und 3:** Folgen der Bewilligung: Die an dem Akt Beteiligten sind zu verständigen, und der Rekurs gegen die
    Bewilligung ist ausgeschlossen. Erstes Ergebnis: Verständigung, zweites: Rekurs.
    * @key p93/abs4/satz2
    * @key p93/abs4/satz3 -/
def folgenDerBewilligung93 (stichtag : Datum) (bewilligt : Bool) : Option (Ausgang × Ausgang) :=
  abFassung ⟨2007, 7, 1⟩ stichtag (if bewilligt then (.besteht, .ausgeschlossen) else (.nichtGeregelt, .nichtGeregelt))

/-! ## Beispiele -/

/-- Eine Person ohne Beziehung zur Urkunde, deren Interesse und Bedenken offen sind. -/
def niemand : Verlangend := ⟨false, false, false, false, .nein, false, false, false, .offen, .offen⟩

/-- Ein fremder Dritter ohne Beteiligung. -/
def dritter (interesse bedenken : Wertung) : Verlangend := { niemand with rechtlichesInteresse := interesse, bedenken := bedenken }

/-- Die an der Errichtung beteiligte Partei, die im eigenen Namen handelt. -/
def partei : Verlangend := { niemand with errichtungspartei := true, imEigenenNamenBeteiligt := true }

/-- Die Lage ohne Besonderheiten, die verfügende Person lebt. -/
def lebend : Lage93 := ⟨false, false, false, false, false, false⟩

/-- Die Lage nach dem Tod und der Übernahme durch den Gerichtskommissär. -/
def uebernommen : Lage93 := { lebend with verstorben := true, vomGerichtskommissaerUebernommen := true }

theorem no_herausgabe_beispiele :
    herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung lebend partei = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung lebend { niemand with vertreter := true, rechtlichesInteresse := .ja, bedenken := .nein }
      = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .beglaubigteAbschrift lebend { niemand with vertreter := true, rechtlichesInteresse := .nein }
      = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht lebend (dritter .ja .nein) = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht lebend (dritter .ja .ja) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einfacheAbschrift lebend (dritter .ja .offen) = some .offen
    ∧ herausgabe ⟨2026, 12, 24⟩ .beurkundung81bis89a .beurkundung lebend (dritter .ja .offen) = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .beurkundung81bis89a .beurkundung lebend (dritter .nein .offen) = some .nichtGeregelt
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung { lebend with vollmachtFehlt69a := true } partei = some .ausgeschlossen
    ∧ herausgabe ⟨2007, 6, 30⟩ .notariatsakt .ausfertigung lebend (dritter .ja .nein) = none
    ∧ herausgabe ⟨2007, 7, 1⟩ .notariatsakt .ausfertigung lebend (dritter .ja .nein) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht lebend { niemand with rechtsnachfolger := .offen, rechtlichesInteresse := .nein }
      = some .offen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht lebend { niemand with rechtsnachfolger := .offen, rechtlichesInteresse := .ja, bedenken := .nein }
      = some .besteht
    ∧ erteiltRichtig91 ⟨2026, 12, 24⟩ true .sonstiger = some .ausgeschlossen
    ∧ auftragAnfuehren91 ⟨2026, 12, 24⟩ .andererNotarMitAuftrag false = some false := by decide

/-- § 93 Abs 1 und § 95 Abs 1: Die Abrede über Ausfertigungen und die über Abschriften wirken getrennt. -/
theorem no_abreden_getrennt :
    let nurAusfertigung := { lebend with ausfertigungAbredeSchliesstAus := true }
    let nurAbschrift := { lebend with abschriftAbredeSchliesstAus := true }
    herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung nurAusfertigung partei = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .beglaubigteAbschrift nurAusfertigung partei = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einfacheAbschrift nurAusfertigung partei = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht nurAusfertigung partei = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .zeugnisVorhandensein nurAusfertigung partei = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung nurAbschrift partei = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .beglaubigteAbschrift nurAbschrift partei = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht nurAbschrift partei = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .zeugnisVorhandensein nurAbschrift partei = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht nurAbschrift (dritter .ja .nein) = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung { lebend with ausfertigungAbredeLaesstZu := true } (dritter .nein .offen)
      = some .besteht := by decide

/-- Die Personen der Tabelle, in dieser Reihenfolge: Errichtungspartei, von ihr Berechtigter, Vertreter, Rechtsnachfolger, verfügende
    Person, Machthaber mit Spezialvollmacht, Dritter mit Interesse ohne Bedenken, Dritter ohne Interesse. -/
def personen : List Verlangend :=
  [partei, { niemand with vonParteiBerechtigt := true, rechtlichesInteresse := .nein },
   { niemand with vertreter := true, rechtlichesInteresse := .nein }, { niemand with rechtsnachfolger := .ja, rechtlichesInteresse := .nein },
   { partei with verfuegend := true }, { niemand with machthaberMitSpezialvollmacht := true, rechtlichesInteresse := .nein },
   dritter .ja .nein, dritter .nein .offen]

/-- Eine Zeile der Tabelle am 31. Juli 2026: `b` besteht, `a` ausgeschlossen, `o` offen, `n` nicht geregelt. -/
def zeile (l : Lage93) (u : Urkunde) (s : Stueck) : String :=
  String.ofList (personen.map (fun p => match herausgabe ⟨2026, 7, 31⟩ u s l p with
    | some .besteht => 'b' | some .ausgeschlossen => 'a' | some .offen => 'o' | some .nichtGeregelt => 'n' | none => '-'))

/-- Die Spalten: Ausfertigung, beglaubigte Abschrift, einfache Abschrift, Einsicht, Beurkundung, Zeugnis. -/
def tabelle (l : Lage93) (u : Urkunde) : List String :=
  [Stueck.ausfertigung, .beglaubigteAbschrift, .einfacheAbschrift, .einsicht, .beurkundung, .zeugnisVorhandensein].map (zeile l u)

/-- **Urkundenart × Form × Person zu Lebzeiten.** Je Zeile eine Form, je Zeichen eine Person aus `personen`. -/
theorem no_herausgabe_tabelle_lebend :
    tabelle lebend .notariatsakt = ["bbaabaaa", "babbbaba", "babbbaba", "babbbaba", "nnnnnnnn", "babbbaba"]
    ∧ tabelle lebend .notariatsaktLetztwillig = ["aaaabbaa", "aaaabbaa", "aaaabbaa", "oaoobboa", "nnnnnnnn", "aaaabbaa"]
    ∧ tabelle lebend .protokollLetztwillig = ["nnnnnnnn", "aaaabbaa", "aaaabbaa", "nnnnnnnn", "aaaabbaa", "nnnnnnnn"]
    ∧ tabelle lebend .uebergebeneLetztwillige = ["nnnnnnnn", "aaaabbaa", "aaaabbaa", "nnnnnnnn", "aaaabbaa", "nnnnnnnn"]
    ∧ tabelle lebend .beurkundung81bis89a = ["nnnnnnnn", "nnnnnnnn", "nnnnnnnn", "nnnnnnnn", "onnnonbn", "nnnnnnnn"]
    ∧ tabelle lebend .protokollZurBeurkundung = ["nnnnnnnn", "onnnonbn", "nnnnnnnn", "nnnnnnnn", "nnnnnnnn", "nnnnnnnn"] := by decide

/-- **Urkundenart × Form × Person nach der Übernahme durch den Gerichtskommissär.** -/
theorem no_herausgabe_tabelle_nach_uebernahme :
    tabelle uebernommen .notariatsakt = ["bbaabaaa", "babbbaba", "babbbaba", "babbbaba", "nnnnnnnn", "babbbaba"]
    ∧ tabelle uebernommen .notariatsaktLetztwillig = ["oooooooa", "oooboooa", "oooboooa", "oooboooa", "nnnnnnnn", "oooboooa"]
    ∧ tabelle uebernommen .protokollLetztwillig = ["nnnnnnnn", "oooooooo", "oooooooo", "nnnnnnnn", "oooooooo", "nnnnnnnn"]
    ∧ tabelle uebernommen .uebergebeneLetztwillige = ["nnnnnnnn", "oooooooo", "oooooooo", "nnnnnnnn", "oooooooo", "nnnnnnnn"]
    ∧ tabelle uebernommen .beurkundung81bis89a = ["nnnnnnnn", "nnnnnnnn", "nnnnnnnn", "nnnnnnnn", "onnnonbn", "nnnnnnnn"]
    ∧ tabelle uebernommen .protokollZurBeurkundung = ["nnnnnnnn", "onnnonbn", "nnnnnnnn", "nnnnnnnn", "nnnnnnnn", "nnnnnnnn"] := by decide

/-- § 96 Abs 2 nach dem Tod: Lage und Person entscheiden (Übernahme, Rechtsnachfolge, Abrede, Bedenken). -/
theorem no_testament_nach_tod_beispiele :
    let tot := { lebend with verstorben := true }
    let rn : Verlangend := { niemand with rechtsnachfolger := .ja, rechtlichesInteresse := .nein }
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift tot rn = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht tot rn = some .offen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht tot (dritter .nein .offen) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht tot (dritter .ja .ja) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift { uebernommen with abschriftAbredeSchliesstAus := true } rn
      = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht { uebernommen with abschriftAbredeSchliesstAus := true } rn
      = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift uebernommen
        { niemand with rechtsnachfolger := .offen, rechtlichesInteresse := .nein } = some .offen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift uebernommen
        { niemand with interessentenStimmenZu := true, rechtlichesInteresse := .nein } = some .offen := by decide

theorem no_testament_herausgabe_beispiele :
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift lebend (dritter .ja .nein) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .ausfertigung lebend { niemand with verfuegend := true } = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .beglaubigteAbschrift lebend { niemand with machthaberMitSpezialvollmacht := true }
      = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht lebend (dritter .nein .offen) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht lebend (dritter .ja .nein) = some .offen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .beglaubigteAbschrift { lebend with verstorben := true }
        (dritter .ja .nein) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .beglaubigteAbschrift uebernommen (dritter .ja .nein) = some .offen
    ∧ herausgabe ⟨2026, 7, 31⟩ .uebergebeneLetztwillige .einfacheAbschrift lebend (dritter .ja .nein) = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 8, 1⟩ .uebergebeneLetztwillige .einfacheAbschrift lebend (dritter .ja .nein) = some .nichtGeregelt
    ∧ uebernahmeTagAnmerken96 ⟨2026, 12, 24⟩ true false = some false := by decide

theorem no_weitere_ausfertigung_beispiele :
    weitereAusfertigung93 ⟨2026, 12, 24⟩ false ⟨false, false, false⟩ = some .besteht
    ∧ weitereAusfertigung93 ⟨2026, 12, 24⟩ true ⟨false, false, false⟩ = some .ausgeschlossen
    ∧ weitereAusfertigung93 ⟨2026, 12, 24⟩ true ⟨false, true, false⟩ = some .besteht
    ∧ weitereAusfertigung93 ⟨2009, 12, 31⟩ false ⟨false, false, false⟩ = some .ausgeschlossen
    ∧ weitereAusfertigung93 ⟨2010, 1, 1⟩ false ⟨false, false, false⟩ = some .besteht
    ∧ auftragZulaessig93 ⟨2026, 12, 24⟩ .ja .nein = some .ja
    ∧ auftragZulaessig93 ⟨2026, 12, 24⟩ .ja .ja = some .nein
    ∧ ortRichtig93 ⟨2026, 12, 24⟩ false = some false
    ∧ erledigungRichtig93 ⟨2026, 12, 24⟩ true false = some false
    ∧ erledigungRichtig93 ⟨2026, 12, 24⟩ false false = some true
    ∧ folgenDerBewilligung93 ⟨2026, 12, 24⟩ true = some (.besteht, .ausgeschlossen)
    ∧ folgenDerBewilligung93 ⟨2026, 12, 24⟩ false = some (.nichtGeregelt, .nichtGeregelt)
    ∧ beschwerde95 ⟨2026, 12, 24⟩ true = some .besteht
    ∧ beschwerde95 ⟨2026, 12, 24⟩ false = some .nichtGeregelt := by decide

theorem no_erteilen_beispiele :
    erteiltRichtig91 ⟨2026, 12, 24⟩ true .verwahrenderNotar = some .besteht
    ∧ erteiltRichtig91 ⟨2026, 12, 24⟩ false .verwahrenderNotar = some .ausgeschlossen
    ∧ erteiltRichtig91 ⟨2026, 12, 24⟩ false .uebernehmer146 = some .besteht
    ∧ kennzeichnungRichtig92 ⟨2026, 12, 24⟩ .abschrift (some .ausfertigung) = some false
    ∧ kennzeichnungRichtig92 ⟨2026, 12, 24⟩ .ausdruck none = some false
    ∧ kennzeichnungRichtig92 ⟨2026, 12, 24⟩ .ausfertigung (some .ausfertigung) = some true
    ∧ beschwerde97 ⟨2026, 12, 24⟩ .beurkundung81bis89a true = some .besteht
    ∧ beschwerde97 ⟨2026, 12, 24⟩ .notariatsakt true = some .nichtGeregelt := by decide

/-- Jede Regel rechnet erst ab dem Beginn der gelesenen Fassung; dazu Grenzfälle der Verknüpfungen. -/
theorem no_herausgabe_fassungen_beispiele :
    herausgabe ⟨2026, 12, 24⟩ .notariatsakt .einsicht { lebend with abschriftAbredeSchliesstAus := true }
      { niemand with vertreter := true, rechtlichesInteresse := .nein } = some .ausgeschlossen
    ∧ erteiltRichtig91 ⟨2008, 6, 30⟩ true .sonstiger = none
    ∧ (erteiltRichtig91 ⟨2008, 7, 1⟩ true .sonstiger).isSome
    ∧ auftragAnfuehren91 ⟨2008, 6, 30⟩ .sonstiger true = none
    ∧ (auftragAnfuehren91 ⟨2008, 7, 1⟩ .sonstiger true).isSome
    ∧ kennzeichnungRichtig92 ⟨2007, 6, 30⟩ .abschrift none = none
    ∧ (kennzeichnungRichtig92 ⟨2007, 7, 1⟩ .abschrift none).isSome
    ∧ herausgabe ⟨2007, 6, 30⟩ .notariatsakt .ausfertigung lebend partei = none
    ∧ (herausgabe ⟨2007, 7, 1⟩ .notariatsakt .ausfertigung lebend partei).isSome
    ∧ herausgabe ⟨2007, 6, 30⟩ .notariatsakt .zeugnisVorhandensein lebend partei = none
    ∧ (herausgabe ⟨2007, 7, 1⟩ .notariatsakt .zeugnisVorhandensein lebend partei).isSome
    ∧ herausgabe ⟨1989, 7, 31⟩ .notariatsakt .einsicht lebend partei = none
    ∧ (herausgabe ⟨1989, 8, 1⟩ .notariatsakt .einsicht lebend partei).isSome
    ∧ herausgabe ⟨2007, 6, 30⟩ .beurkundung81bis89a .beurkundung lebend partei = none
    ∧ (herausgabe ⟨2007, 7, 1⟩ .beurkundung81bis89a .beurkundung lebend partei).isSome
    ∧ herausgabe ⟨2007, 6, 30⟩ .protokollZurBeurkundung .beglaubigteAbschrift lebend partei = none
    ∧ (herausgabe ⟨2007, 7, 1⟩ .protokollZurBeurkundung .beglaubigteAbschrift lebend partei).isSome
    ∧ herausgabe ⟨2005, 12, 31⟩ .notariatsaktLetztwillig .ausfertigung lebend partei = none
    ∧ (herausgabe ⟨2006, 1, 1⟩ .notariatsaktLetztwillig .ausfertigung lebend partei).isSome
    ∧ uebernahmeTagAnmerken96 ⟨2005, 12, 31⟩ false false = none
    ∧ (uebernahmeTagAnmerken96 ⟨2006, 1, 1⟩ false false).isSome
    ∧ beschwerde97 ⟨2007, 6, 30⟩ .beurkundung81bis89a true = none
    ∧ (beschwerde97 ⟨2007, 7, 1⟩ .beurkundung81bis89a true).isSome
    ∧ weitereAusfertigung93 ⟨2007, 6, 30⟩ false ⟨false, false, false⟩ = none
    ∧ (weitereAusfertigung93 ⟨2007, 7, 1⟩ false ⟨false, false, false⟩).isSome
    ∧ auftragZulaessig93 ⟨2007, 6, 30⟩ .ja .nein = none
    ∧ (auftragZulaessig93 ⟨2007, 7, 1⟩ .ja .nein).isSome
    ∧ ortRichtig93 ⟨2007, 6, 30⟩ true = none
    ∧ (ortRichtig93 ⟨2007, 7, 1⟩ true).isSome
    ∧ erledigungRichtig93 ⟨2007, 6, 30⟩ true true = none
    ∧ (erledigungRichtig93 ⟨2007, 7, 1⟩ true true).isSome
    ∧ folgenDerBewilligung93 ⟨2007, 6, 30⟩ true = none
    ∧ (folgenDerBewilligung93 ⟨2007, 7, 1⟩ true).isSome
    ∧ beschwerde95 ⟨1989, 7, 31⟩ true = none
    ∧ (beschwerde95 ⟨1989, 8, 1⟩ true).isSome
    ∧ auftragAnfuehren91 ⟨2026, 12, 24⟩ .verwahrenderNotar false = some true
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .zeugnisVorhandensein lebend { niemand with vertreter := true, rechtlichesInteresse := .nein } = some .besteht
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsakt .zeugnisVorhandensein { lebend with vollmachtFehlt69a := true } partei = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .ausfertigung lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .zeugnisVorhandensein lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .zeugnisVorhandensein { lebend with vollmachtFehlt69a := true } { niemand with verfuegend := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .protokollLetztwillig .beurkundung lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .protokollLetztwillig .beglaubigteAbschrift lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 12, 24⟩ .protokollLetztwillig .einfacheAbschrift lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 7, 31⟩ .uebergebeneLetztwillige .beurkundung lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 8, 1⟩ .uebergebeneLetztwillige .beurkundung lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .nichtGeregelt
    ∧ herausgabe ⟨2026, 7, 31⟩ .uebergebeneLetztwillige .beglaubigteAbschrift lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .ausgeschlossen
    ∧ herausgabe ⟨2026, 8, 1⟩ .uebergebeneLetztwillige .beglaubigteAbschrift lebend { dritter .ja .nein with interessentenStimmenZu := true } = some .nichtGeregelt
    ∧ uebernahmeTagAnmerken96 ⟨2026, 12, 24⟩ false false = some true
    ∧ ortRichtig93 ⟨2026, 12, 24⟩ true = some true
    ∧ erledigungRichtig93 ⟨2026, 12, 24⟩ true true = some true := by decide

end AustrianLawLean.NO.Herausgabe
