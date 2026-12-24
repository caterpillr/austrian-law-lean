import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.SeeversicherungEntschaedigung
import AustrianLawLean.UGB.DistanzfrachtZusammengesetzteReise
import AustrianLawLean.UGB.SeeversicherungAbrechnung
import AustrianLawLean.UGB.SeeversicherungUnfall

/-!
# Seeversicherung: Abandonerklärung, Übergang der Rechte und Zahlung (§§ 866 bis 871 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 866 (`NOR12022403`), § 867 (`NOR12022404`), § 868 (`NOR12022405`), § 869 (`NOR12022406`), § 870 (`NOR12022407`), § 871 (`NOR12022408`).

Weiter zitiert: § 630 (`NOR12022164`), § 631 (`NOR12022165`), § 819 (`NOR12022356`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Fünfter Titel ‚Umfang des Schadens‘. Laut RIS in Kraft seit 1. März 1939; je eine gespeicherte Fassung. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG).

**Distanzfracht.** § 868 Abs 3 verweist auf die Regeln der Distanzfracht (§§ 630, 631): Die Funktion dazu wird benützt; der nach § 631 bewertete Anteil der Reise ist Eingabe. Verteilt werden kann nur die Nettofracht.

Zitate:
* **§ 866 UGB:**
  * § 866 Abs 1: „Die Abandonerklärung muß, um gültig zu sein, ohne Vorbehalt oder Bedingung erfolgen und sich auf den ganzen versicherten Gegenstand erstrecken, soweit dieser zur Zeit des Unfalls den Gefahren der See ausgesetzt war.“
  * § 866 Abs 2: „Wenn jedoch nicht zum vollen Werte versichert war, so ist der Versicherte nur den verhältnismäßigen Teil des versicherten Gegenstandes zu abandonnieren verpflichtet.“
  * § 866 Abs 3: „Die Abandonerklärung ist unwiderruflich.“
* **§ 867 UGB:**
  * § 867 Satz 1: „Die Abandonerklärung ist ohne rechtliche Wirkung, wenn die Tatsachen, auf welche sie gestützt wird, sich nicht bestätigen oder zur Zeit der Mitteilung der Erklärung nicht mehr bestehen.“
  * § 867 Satz 2: „Dagegen bleibt sie für beide Teile verbindlich, auch wenn sich später Umstände ereignen, deren früherer Eintritt das Recht zum Abandon ausgeschlossen haben würde.“
* **§ 868 UGB:**
  * § 868 Abs 1: „Durch Abandonerklärung gehen auf den Versicherer alle Rechte über, die dem Versicherten in Ansehung des abandonnierten Gegenstandes zustanden.“
  * § 868 Abs 2: „Der Versicherte hat dem Versicherer Gewähr zu leisten wegen der auf dem abandonnierten Gegenstande zur Zeit der Abandonerklärung haftenden dinglichen Rechte, es sei denn, daß sich diese auf Gefahren gründen, für die der Versicherer nach dem Versicherungsvertrag aufzukommen hat.“
  * § 868 Abs 3 Satz 1: „Wird das Schiff abandonniert, so gebührt dem Versicherer des Schiffes die Nettofracht der Reise, auf welcher sich der Unfall zugetragen hat, soweit die Fracht erst nach der Abandonerklärung verdient ist.“
  * § 868 Abs 3 Satz 2: „Dieser Teil der Fracht wird nach den für die Ermittelung der Distanzfracht geltenden Vorschriften berechnet.“
  * § 868 Abs 4: „Den hiernach für den Versicherten entstehenden Verlust hat, wenn die Fracht selbständig versichert ist, der Versicherer der Fracht zu tragen.“
* **§ 869 UGB:**
  * § 869 Abs 1 Satz 1: „Die Zahlung der Versicherungssumme kann erst verlangt werden, nachdem die zur Rechtfertigung des Abandons dienenden Urkunden dem Versicherer mitgeteilt sind und eine angemessene Frist zu deren Prüfung abgelaufen ist.“
  * § 869 Abs 1 Satz 2: „Wird wegen Verschollenheit des Schiffes abandonniert, so gehören zu den mitzuteilenden Urkunden glaubhafte Bescheinigungen über die Zeit, in welcher das Schiff den Abgangshafen verlassen hat, und über die Nichtankunft des Schiffes im Bestimmungshafen während der Verschollenheitsfrist.“
  * § 869 Abs 2 Satz 1: „Der Versicherte ist verpflichtet, bei der Abandonerklärung, soweit er dazu imstande ist, dem Versicherer anzuzeigen, ob und welche andere den abandonnierten Gegenstand betreffende Versicherungen genommen sind, sowie ob und welche Bodmereischulden oder sonstige Belastungen darauf haften.“
  * § 869 Abs 2 Satz 2: „Ist die Anzeige unterblieben, so kann der Versicherer die Zahlung der Versicherungssumme so lange verweigern, bis die Anzeige nachträglich geschehen ist; wenn eine Zahlungsfrist bedungen ist, so beginnt diese erst mit dem Zeitpunkt, in welchem die Anzeige nachgeholt wird.“
* **§ 870 UGB:**
  * § 870 Abs 1: „Der Versicherte ist verpflichtet, auch nach der Abandonerklärung für die Rettung der versicherten Sachen und für die Abwendung größerer Nachteile nach § 819 und zwar so lange zu sorgen, bis der Versicherer selbst dazu imstande ist.“
  * § 870 Abs 2: „Erfährt der Versicherte, daß ein für verloren erachteter Gegenstand wieder zum Vorscheine gekommen ist, so muß er dies dem Versicherer sofort anzeigen und ihm auf Verlangen die zur Erlangung oder Verwertung des Gegenstandes erforderliche Hilfe leisten.“
  * § 870 Abs 3: „Die Kosten hat der Versicherer zu ersetzen; auch hat er den Versicherten auf Verlangen mit einem angemessenen Vorschusse zu versehen.“
* **§ 871 UGB:**
  * § 871: „Der Versicherte muß dem Versicherer, wenn dieser die Rechtmäßigkeit des Abandons anerkennt, auf dessen Verlangen und auf dessen Kosten über den nach § 868 durch die Abandonerklärung eingetretenen Übergang der Rechte eine öffentlich beglaubigte Anerkennungsurkunde (Abandonrevers) erteilen und die auf die abandonnierten Gegenstände sich beziehenden Urkunden ausliefern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS, Justiz, Rechtssätze): ‚UGB §N‘ und ‚HGB §N‘ je für die §§ 850 bis 884: keine Treffer. Wortsuchen in Justiz, VwGH und VfGH, je in Rechtssätzen und Entscheidungstexten (Trefferzahlen Justiz, Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 und 2, ‚Transportversicherung‘ 33 und 120, ‚Totalverlust‘ 9 und 159, ‚Abandon‘ 4 und 2, ‚Strandung‘ 0 und 6, ‚Verschollenheit‘ 6 und 32, ‚Teilschaden‘ 9 und 91, ‚Seeschiff UND Versicherer‘ 0 und 1; VwGH: ‚Totalverlust‘ 2 und 45, ‚Transportversicherung‘ 0 und 12, ‚Verschollenheit‘ 1 und 1, ‚Teilschaden‘ 0 und 1, sonst 0; VfGH: ‚Totalverlust‘ 0 und 4, ‚Transportversicherung‘ 0 und 2, ‚Verschollenheit‘ 1 und 4, sonst 0. Gelesen wurden nur die unten genannten Fundstellen, die übrigen Treffer nicht. Zu den §§ 850 bis 884 wurde darin keine Entscheidung gefunden. Die vier Rechtssätze zu ‚Abandon‘ betreffen die Haftpflichtversicherung, nicht den Abandon des UGB.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 866 Abs 2 sagt nicht, wie bei Unterversicherung gerundet wird; zwischen den Grenzen bleibt die Gültigkeit offen.
* § 868 Abs 3 sagt ‚soweit die Fracht erst nach der Abandonerklärung verdient ist‘; der Anteil der Reise danach ist Eingabe.
* § 870 Abs 1 regelt nur die Zeit nach der Erklärung; davor gilt die Pflicht nach § 819 (`SeeversicherungUnfall.pflichten819`), die nicht davon abhängt, ob der Versicherer selbst handeln kann.
* § 869 Abs 2 sagt nicht, was gilt, wenn der Versicherte zur Anzeige nicht imstande war; das Modell lässt dann die Verweigerung offen.

## Befunde

* **Befund:** Die Überlassungserklärung (Abandonerklärung) gilt nur ohne Vorbehalt oder Bedingung und für den ganzen gefährdeten Gegenstand (bei Unterversicherung für den Anteil) und ist unwiderruflich. Ohne Wirkung ist sie, wenn die Tatsachen nicht stimmen oder bei der Mitteilung nicht mehr bestehen (`gueltigkeit_866`, `wirkung_867`).
* **Befund:** Mit ihr gehen alle Rechte an dem Gegenstand auf den Versicherer über; beim Schiff auch die Nettofracht, soweit sie erst danach verdient wird (`uebergang_gewaehr_868`, `fracht_868`).
* **Befund:** Um die Rettung muss sich der Versicherte beim Unfall immer kümmern; nach der Erklärung nur, bis der Versicherer es selbst kann (`pflichten_870_871`).
* **Befund:** Die Summe ist erst fällig, wenn die Urkunden vorliegen und geprüft werden konnten; fehlt die Meldung anderer Versicherungen und Belastungen, darf der Versicherer zurückhalten (`zahlung_869`, `anzeige_869`).

## Nicht modelliert

* Die Höhe einer angemessenen Prüffrist und eines angemessenen Vorschusses.
* Was der Versicherer der Fracht für den Verlust nach § 868 Abs 4 zahlt: Das richtet sich nach Versicherungssumme und Wert der Frachtversicherung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 866 bis 871 UGB (Seeversicherung: Abandonerklärung, Übergang der Rechte, Fracht, Zahlung, Sorge für die Rettung) | `gueltigkeit_866`, `wirkung_867`, `fracht_868`, `zahlung_869`, `pflichten_870_871`

namespace AustrianLawLean.UGB.SeeversicherungAbandonWirkung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungAbrechnung (anteil843)
open AustrianLawLean.UGB.SeeversicherungUnfall (pflichten819)
open AustrianLawLean.UGB.DistanzfrachtZusammengesetzteReise (distanzfrachtCent)

/-! ## Gültigkeit der Erklärung (§§ 866, 867) -/

/-- Eine Abandonerklärung: ohne Vorbehalt, ohne Bedingung, und der abandonnierte Wert gegenüber dem zur Zeit des Unfalls den Gefahren der See ausgesetzten Wert. -/
structure Erklaerung866 where
  vorbehalt : Wertung
  bedingung : Wertung
  abandonniertCent : Nat
  ausgesetztCent : Nat
  summeCent : Nat
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 866 Abs 1 und 2: Die Erklärung gilt nur ohne Vorbehalt und Bedingung und muss den ganzen versicherten Gegenstand erfassen, soweit er ausgesetzt war (auch wenn das mehr ist als der Versicherungswert, etwa bei zu niedriger Taxe); bei Unterversicherung genügt der verhältnismäßige Teil (Summe zu Wert). Zwischen den beiden Rundungsgrenzen ist offen, ob der Teil reicht.

@key 10001702/p866/abs1
@key 10001702/p866/abs2 -/
def gueltig866 (e : Erklaerung866) : Wertung :=
  let noetig := anteil843 e.summeCent e.wertCent e.ausgesetztCent
  let umfang : Wertung :=
    if noetig.obereCent ≤ e.abandonniertCent then .ja
    else if e.abandonniertCent < noetig.untereCent then .nein else .offen
  Wertung.und e.vorbehalt.nicht (Wertung.und e.bedingung.nicht umfang)

/-- § 867: Die Erklärung ist ohne Wirkung, wenn die Tatsachen, auf die sie gestützt ist, sich nicht bestätigen oder zur Zeit ihrer Mitteilung nicht mehr bestehen.

@key 10001702/p867/t1/satz1 -/
def wirkung867 (tatsachenBestaetigt bestehenBeiMitteilung : Wertung) : Wertung :=
  Wertung.und tatsachenBestaetigt bestehenBeiMitteilung

/-- § 866 Abs 3 und § 867 Satz 2: Eine gültige und wirksame Erklärung bindet beide Teile; weder Widerruf noch spätere Umstände ändern das.

@key 10001702/p866/abs3
@key 10001702/p867/t1/satz2 -/
def bindend (gueltig wirksam : Wertung) (_widerrufErklaert _spaetereUmstaende : Bool) : Wertung :=
  Wertung.und gueltig wirksam

/-! ## Übergang der Rechte und Fracht (§ 868) -/

/-- § 868 Abs 1: Durch die Abandonerklärung gehen alle Rechte des Versicherten am abandonnierten Gegenstand über. ‚nein‘: Die Erklärung ist ungültig oder ohne rechtliche Wirkung (§ 867), durch sie geht nichts über. ‚offen‘: Gültigkeit oder Wirkung steht nicht fest.

@key 10001702/p868/abs1 -/
def uebergang868 (gueltigUndWirksam : Wertung) : Wertung := gueltigUndWirksam

/-- § 868 Abs 2: Gewähr für dingliche Rechte, die zur Zeit der Erklärung auf dem Gegenstand haften, außer sie gründen sich auf Gefahren, für die der Versicherer aufzukommen hat.

@key 10001702/p868/abs2 -/
def gewaehr868 (haftetZurZeitDerErklaerung ausVersicherterGefahr : Wertung) : Wertung :=
  Wertung.und haftetZurZeitDerErklaerung ausVersicherterGefahr.nicht

/-- Was der Versicherer der Fracht nach § 868 Abs 4 zu tragen hat. -/
inductive Frachtlast868 where
  /-- Die Fracht ist nicht selbständig versichert: Abs 4 trifft keinen Versicherer. -/
  | nichtSelbstaendigVersichert
  /-- Selbständig versichert, aber der Anteil der Reise nach der Erklärung steht nicht fest. -/
  | anteilUnbekannt
  /-- Der dem Versicherten entstehende Verlust, mit Rundungsspanne. -/
  | verlust (untereCent obereCent : Nat)
  deriving DecidableEq, Repr

/-- Wer welchen Teil der Fracht erhält oder trägt (§ 868 Abs 3 und 4), mit Rundungsspanne. -/
structure Frachtaufteilung868 where
  /-- Der Teil der Nettofracht, der an den Schiffsversicherer geht. -/
  schiffsversicherer : Option (Nat × Nat)
  /-- Der dem Versicherten entstehende Verlust, den der Frachtversicherer trägt. -/
  frachtversicherer : Frachtlast868
  deriving DecidableEq, Repr

/-- § 868 Abs 3 und 4: Wird das Schiff abandonniert, gebührt dem Schiffsversicherer die Nettofracht der Unfallreise, soweit sie erst nach der Erklärung verdient ist; berechnet nach den Regeln der Distanzfracht (`anteilNachErklaerung`: der nach § 631 bewertete Anteil der Reise nach der Erklärung). Ist die Fracht selbständig versichert, trägt ihr Versicherer den Verlust, der dem Versicherten dadurch entsteht (was er nach Summe und Wert seiner Versicherung zahlt, ist hier nicht gerechnet).

@key 10001702/p868/abs3/satz1
@key 10001702/p868/abs3/satz2
@key 10001702/p868/abs4 -/
def fracht868 (nettofrachtCent : Nat) (anteilNachErklaerung : Option (Nat × Nat)) (frachtSelbstaendigVersichert : Bool) :
    Frachtaufteilung868 :=
  let teil := distanzfrachtCent nettofrachtCent anteilNachErklaerung .ohne
  ⟨teil,
    if frachtSelbstaendigVersichert then
      match teil with
      | some (u, o) => .verlust u o
      | none => .anteilUnbekannt
    else .nichtSelbstaendigVersichert⟩

/-! ## Zahlung, Anzeigen und Kosten (§§ 869 bis 871) -/

/-- § 869 Abs 1: Die Zahlung kann erst verlangt werden, wenn die Urkunden mitgeteilt sind und eine angemessene Prüffrist abgelaufen ist; bei Verschollenheit gehören dazu Bescheinigungen über die Abfahrt und die Nichtankunft während der Verschollenheitsfrist.

@key 10001702/p869/abs1/satz1
@key 10001702/p869/abs1/satz2 -/
def zahlungVerlangbar869 (urkundenMitgeteilt angemessenePrueffristAbgelaufen : Wertung) (verschollenheit : Bool)
    (bescheinigungAbfahrt bescheinigungNichtankunft : Wertung) : Wertung :=
  Wertung.und urkundenMitgeteilt (Wertung.und angemessenePrueffristAbgelaufen
    (if verschollenheit then Wertung.und bescheinigungAbfahrt bescheinigungNichtankunft else .ja))

/-- § 869 Abs 2: Ist die Anzeige anderer Versicherungen, Bodmereischulden oder Belastungen unterblieben, obwohl der Versicherte dazu imstande war, darf der Versicherer die Zahlung verweigern. ‚offen‘: nicht imstande und unterblieben (ob dann verweigert werden darf, sagt der Absatz nicht).

@key 10001702/p869/abs2/satz1
@key 10001702/p869/abs2/satz2 -/
def verweigerung869 (imstande unterblieben : Wertung) : Wertung :=
  match imstande with
  | .ja => unterblieben
  | .nein => if unterblieben = .nein then .nein else .offen
  | .offen => if unterblieben = .nein then .nein else .offen

/-- Wann eine vereinbarte Zahlungsfrist beginnt. -/
inductive Fristbeginn869 where
  | nochNicht
  | am (d : Datum)
  /-- § 869 Abs 2 sagt nichts: die Anzeige war nicht unterblieben. -/
  | nichtNachAbs2
  deriving DecidableEq, Repr

/-- § 869 Abs 2 Satz 2 zweiter Halbsatz: Bei unterbliebener Anzeige beginnt eine vereinbarte Zahlungsfrist erst mit der Nachholung.

@key 10001702/p869/abs2/satz2 -/
def fristbeginn869 (anzeigeUnterblieben : Bool) (nachholung : Option Datum) : Fristbeginn869 :=
  if anzeigeUnterblieben then
    match nachholung with
    | some d => .am d
    | none => .nochNicht
  else .nichtNachAbs2

/-- § 870 Abs 1: Nach der Erklärung sorgt der Versicherte weiter für Rettung und Abwendung größerer Nachteile (§ 819), bis der Versicherer selbst dazu imstande ist. Vor der Erklärung (`erklaert = .nein`) gilt die Pflicht nach § 819 (`pflichten819`; `unfall`: Es hat sich ein Unfall zugetragen). Ist offen, ob erklärt wurde, steht nur fest, was in beiden Fällen gleich ist.

@key 10001702/p870/abs1 -/
def rettungspflicht870 (unfall : Bool) (erklaert versichererSelbstImstande : Wertung) : Wertung :=
  let vorher := (pflichten819 unfall .offen .offen).rettung
  let nachher := versichererSelbstImstande.nicht
  match erklaert with
  | .ja => nachher
  | .nein => vorher
  | .offen => if vorher = nachher then vorher else .offen

/-- Die Pflichten, wenn ein für verloren gehaltener Gegenstand wieder auftaucht. -/
structure Pflichten870 where
  sofortAnzeigen : Wertung
  hilfeLeisten : Wertung
  deriving DecidableEq, Repr

/-- § 870 Abs 2: Erfährt der Versicherte vom Wiederauftauchen, zeigt er es sofort an und hilft auf Verlangen bei Erlangung oder Verwertung.

@key 10001702/p870/abs2 -/
def wiedergefunden870 (fuerVerlorenErachtet erfahrenVomWiederauftauchen versichererVerlangtHilfe : Wertung) : Pflichten870 :=
  let an := Wertung.und fuerVerlorenErachtet erfahrenVomWiederauftauchen
  ⟨an, Wertung.und an versichererVerlangtHilfe⟩

/-- Kostenersatz und Vorschuss (§ 870 Abs 3). `vorschussCent := none`: nicht verlangt oder Höhe nicht festgestellt. -/
structure Kosten870 where
  ersatzCent : Nat
  vorschussCent : Option Nat
  deriving DecidableEq, Repr

/-- § 870 Abs 3: Der Versicherer ersetzt die Kosten (der Maßnahmen nach Abs 1 und 2) und gibt auf Verlangen einen angemessenen Vorschuss; dessen Höhe ist Eingabe.

@key 10001702/p870/abs3 -/
def kosten870 (kostenDerMassnahmenCent : Nat) (vorschussVerlangt : Bool) (angemessenerVorschussCent : Option Nat) : Kosten870 :=
  ⟨kostenDerMassnahmenCent, if vorschussVerlangt then angemessenerVorschussCent else none⟩

/-- § 871: Erkennt der Versicherer die Rechtmäßigkeit des Abandons an und verlangt er es, erteilt der Versicherte auf Kosten des Versicherers eine öffentlich beglaubigte Anerkennungsurkunde (Abandonrevers) und liefert die Urkunden aus.

@key 10001702/p871/t1 -/
def revers871 (anerkannt verlangt : Wertung) : Wertung := Wertung.und anerkannt verlangt

/-! ## Sätze -/

/-- Muster: volle Versicherung, ganzer ausgesetzter Gegenstand abandonniert. -/
def musterErklaerung : Erklaerung866 := ⟨.nein, .nein, 10000, 10000, 10000, 10000⟩

/-- **Befund (§ 866 Abs 1, 2):** Vorbehalt oder Bedingung machen ungültig; ganzer Gegenstand, bei Unterversicherung der Anteil. -/
theorem gueltigkeit_866 :
    gueltig866 musterErklaerung = .ja ∧ gueltig866 { musterErklaerung with vorbehalt := .ja } = .nein ∧
      gueltig866 { musterErklaerung with bedingung := .ja } = .nein ∧ gueltig866 { musterErklaerung with abandonniertCent := 9999 } = .nein ∧
      gueltig866 { musterErklaerung with summeCent := 8000, abandonniertCent := 8000 } = .ja ∧
      gueltig866 { musterErklaerung with summeCent := 8000, abandonniertCent := 7999 } = .nein ∧
      gueltig866 ⟨.nein, .nein, 0, 1, 2, 3⟩ = .offen ∧ gueltig866 { musterErklaerung with vorbehalt := .offen } = .offen := by decide

/-- **Befund (§ 866 Abs 1, 2, ausgesetzt über dem Versicherungswert):** Wert und Summe 100, ausgesetzt 150: 150 sind zu überlassen, bei Summe 80 davon 120. -/
theorem gueltigkeit_866_ueber_wert :
    gueltig866 ⟨.nein, .nein, 150, 150, 100, 100⟩ = .ja ∧ gueltig866 ⟨.nein, .nein, 100, 150, 100, 100⟩ = .nein ∧
      gueltig866 ⟨.nein, .nein, 149, 150, 100, 100⟩ = .nein ∧ gueltig866 ⟨.nein, .nein, 120, 150, 80, 100⟩ = .ja ∧
      gueltig866 ⟨.nein, .nein, 119, 150, 80, 100⟩ = .nein := by decide

/-- **Befund (§§ 866 Abs 3, 867):** Ohne Bestätigung oder Fortbestand keine Wirkung; sonst bindend, auch bei Widerruf und späteren Umständen. -/
theorem wirkung_867 (g w : Wertung) (a b c d : Bool) :
    bindend g w a b = bindend g w c d ∧ wirkung867 .ja .ja = .ja ∧ wirkung867 .nein .ja = .nein ∧ wirkung867 .ja .nein = .nein ∧
      wirkung867 .offen .ja = .offen ∧ bindend .ja .ja true true = .ja ∧ bindend .ja .nein false false = .nein := by
  refine ⟨rfl, ?_⟩; decide

/-- **Befund (§ 868 Abs 1, 2):** Übergang nur durch wirksame Erklärung; Gewähr für dingliche Rechte außer aus versicherten Gefahren. -/
theorem uebergang_gewaehr_868 :
    uebergang868 .ja = .ja ∧ uebergang868 .nein = .nein ∧ uebergang868 .offen = .offen ∧ gewaehr868 .ja .nein = .ja ∧ gewaehr868 .ja .ja = .nein ∧
      gewaehr868 .nein .nein = .nein := by decide

/-- **Befund (§ 868 Abs 3, 4):** Drei Viertel der Reise nach der Erklärung: drei Viertel der Nettofracht. -/
theorem fracht_868 :
    fracht868 1000 (some (3, 4)) false = ⟨some (750, 750), .nichtSelbstaendigVersichert⟩ ∧
      fracht868 1000 (some (3, 4)) true = ⟨some (750, 750), .verlust 750 750⟩ ∧
      fracht868 1000 (some (1, 3)) true = ⟨some (333, 334), .verlust 333 334⟩ ∧ fracht868 1000 none true = ⟨none, .anteilUnbekannt⟩ ∧
      fracht868 1000 none false = ⟨none, .nichtSelbstaendigVersichert⟩ := by decide

/-- **Befund (§ 869 Abs 1):** Erst mit Urkunden und abgelaufener Prüffrist, bei Verschollenheit auch mit beiden Bescheinigungen. -/
theorem zahlung_869 :
    zahlungVerlangbar869 .ja .ja false .nein .nein = .ja ∧ zahlungVerlangbar869 .nein .ja false .ja .ja = .nein ∧
      zahlungVerlangbar869 .ja .nein false .ja .ja = .nein ∧ zahlungVerlangbar869 .ja .ja true .ja .nein = .nein ∧
      zahlungVerlangbar869 .ja .ja true .nein .ja = .nein ∧ zahlungVerlangbar869 .ja .ja true .ja .ja = .ja := by decide

/-- **Befund (§ 869 Abs 2):** Verweigern bis zur Anzeige; die Frist beginnt erst mit der Nachholung. -/
theorem anzeige_869 :
    verweigerung869 .ja .ja = .ja ∧ verweigerung869 .ja .nein = .nein ∧ verweigerung869 .nein .ja = .offen ∧
      verweigerung869 .nein .nein = .nein ∧ verweigerung869 .offen .ja = .offen ∧
      verweigerung869 .offen .nein = .nein ∧ verweigerung869 .offen .offen = .offen ∧ verweigerung869 .nein .offen = .offen ∧
      fristbeginn869 true none = .nochNicht ∧ fristbeginn869 true (some ⟨2026, 3, 1⟩) = .am ⟨2026, 3, 1⟩ ∧
      fristbeginn869 false none = .nichtNachAbs2 := by decide

/-- **Befund (§§ 870, 871):** Sorge bis zur eigenen Möglichkeit des Versicherers; Anzeige sofort, Hilfe auf Verlangen; Revers bei Anerkennung und Verlangen. -/
theorem pflichten_870_871 :
    rettungspflicht870 true .ja .nein = .ja ∧ rettungspflicht870 true .ja .ja = .nein ∧ rettungspflicht870 true .nein .nein = .ja ∧
      rettungspflicht870 true .nein .ja = .ja ∧ rettungspflicht870 false .nein .nein = .offen ∧
      rettungspflicht870 true .offen .nein = .ja ∧ rettungspflicht870 true .offen .ja = .offen ∧
      rettungspflicht870 false .offen .ja = .offen ∧
      wiedergefunden870 .ja .ja .nein = ⟨.ja, .nein⟩ ∧ wiedergefunden870 .ja .ja .ja = ⟨.ja, .ja⟩ ∧
      wiedergefunden870 .ja .nein .ja = ⟨.nein, .nein⟩ ∧ kosten870 500 false (some 100) = ⟨500, none⟩ ∧
      kosten870 500 true (some 100) = ⟨500, some 100⟩ ∧ revers871 .ja .ja = .ja ∧ revers871 .nein .ja = .nein ∧
      revers871 .ja .nein = .nein := by decide

end AustrianLawLean.UGB.SeeversicherungAbandonWirkung
