import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.VStG.Strafverfahren

/-!
# Mautprellerei, Ersatzmaut und Haftung (§§ 19, 20, 21, 23 BStMG 2002)

Fassung: RIS, geltende Fassung am 5. Dezember 2026; die Abfrage mit Datum 1. Jänner 2027 liefert für
§ 19 und § 20 dieselben Dokumentnummern (keine Änderung). BStMG 2002 (Gesetzesnummer 20002090):
§ 19 (`NOR40272742`), § 20 (`NOR40256531`), § 21 (`NOR40152055`), § 23 (`NOR40033318`), § 32
(`NOR40256533`).

Zitate:
* **§ 20 Abs 1 BStMG:** „Kraftfahrzeuglenker, die Mautstrecken benützen, ohne die nach § 10 geschuldete
  zeitabhängige Maut ordnungsgemäß entrichtet zu haben, begehen eine Verwaltungsübertretung und sind
  mit Geldstrafe von 300 € bis zu 3000 € zu bestrafen.“
* **§ 20 Abs 2 BStMG:** „Kraftfahrzeuglenker, die Mautstrecken benützen, ohne die nach § 6 geschuldete
  fahrleistungsabhängige Maut ordnungsgemäß zu entrichten, begehen eine Verwaltungsübertretung und sind
  mit Geldstrafe von 300 € bis zu 3000 € zu bestrafen.“
* **§ 20 Abs 3 BStMG:** „Zulassungsbesitzer, die den Nachweis über die Zuordnung des Fahrzeuges zur
  erklärten EURO-Emissionsklasse, zur erklärten CO 2 -Emissionsklasse oder ab 1. Jänner 2025 über die
  Zuordnung des Fahrzeugs zu einer für Omnibusse gebildeten Tarifgruppe nicht fristgerecht nachholen
  und dadurch die nicht ordnungsgemäße Entrichtung fahrleistungsabhängiger Maut für die Benützung von
  Mautstrecken verursachen (§ 9 Abs. 10 zweiter und vierter Satz), begehen eine Verwaltungsübertretung
  und sind mit Geldstrafe von 300 € bis 3 000 € zu bestrafen.“
* **§ 20 Abs 5 BStMG:** „Taten gemäß Abs. 1 bis 3 werden straflos, wenn der Mautschuldner nach Maßgabe
  des § 19 Abs. 2 bis 5 der Aufforderung zur Zahlung der in der Mautordnung festgesetzten Ersatzmaut
  entspricht.“
* **§ 20 Abs 6 BStMG:** „Die Rückforderung gemäß § 19 ordnungsgemäß gezahlter Ersatzmauten ist
  ausgeschlossen.“
* **§ 32 Abs 1 Satz 2 BStMG:** „Kraftfahrzeuglenker, die diese Mautabschnitte benützen, ohne das nach
  den genannten Gesetzen geschuldete Entgelt ordnungsgemäß zu entrichten, begehen eine
  Verwaltungsübertretung, die als Mautprellerei im Sinn des § 20 Abs. 1 gilt.“
* **§ 21 BStMG:** „Eine Verwaltungsübertretung begeht und ist mit Geldstrafe bis zu 3 000 € zu
  bestrafen, wer 1. der Bestimmung des § 8 Abs. 4 zuwiderhandelt; 2. entgegen § 8c Abs. 3 erster Satz
  nicht gehörig am Vermittlungsverfahren mitwirkt; 3. entgegen § 18 Abs. 2 der Aufforderung zum
  Anhalten nicht Folge leistet.“
* **§ 19 Abs 1 BStMG:** „In der Mautordnung ist für den Fall der nicht ordnungsgemäßen Entrichtung der
  Maut eine Ersatzmaut festzusetzen, die den Betrag von 270 € einschließlich Umsatzsteuer nicht
  übersteigen darf.“
* **§ 19 Abs 2 BStMG:** „Die Mautaufsichtsorgane sind befugt, Lenker, die bei der Begehung einer
  Verwaltungsübertretung gemäß § 20 Abs. 1 und 2 sowie gemäß § 32 Abs. 1 zweiter Satz entweder auf
  frischer Tat oder in engem zeitlichen Zusammenhang mit der Begehung betreten werden, mündlich zur
  Zahlung einer Ersatzmaut aufzufordern. Der Aufforderung wird entsprochen, wenn der Lenker
  unverzüglich die entsprechende Ersatzmaut zahlt. Hierüber ist eine Bescheinigung auszustellen.“
* **§ 19 Abs 3 BStMG:** „Die Mautaufsichtsorgane sind im Fall, dass wegen einer von ihnen dienstlich
  wahrgenommenen Verwaltungsübertretung gemäß § 20 Abs. 1 keine bestimmte Person beanstandet werden
  kann, befugt, am Fahrzeug eine schriftliche Aufforderung zur Zahlung der Ersatzmaut zu hinterlassen.
  Die Aufforderung hat eine Identifikationsnummer und eine Kontonummer zu enthalten. Ihr wird
  entsprochen, wenn die Ersatzmaut binnen zwei Wochen ab Hinterlassung der Aufforderung dem
  angegebenen Konto gutgeschrieben wird und der Überweisungsauftrag die automationsunterstützt
  lesbare, vollständige und richtige Identifikationsnummer enthält.“
* **§ 19 Abs 4 BStMG:** „Kommt es bei einer Verwaltungsübertretung gemäß § 20 sowie § 32 Abs. 1 zweiter
  Satz zu keiner Betretung, so ist die Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft
  befugt, den Zulassungsbesitzer schriftlich zur Zahlung einer Ersatzmaut aufzufordern, sofern der
  Verdacht auf automatischer Überwachung oder dienstlicher Wahrnehmung eines Mautaufsichtsorgans
  beruht. Die Aufforderung hat eine Identifikationsnummer und eine Kontonummer zu enthalten; sie gilt
  dem Zulassungsbesitzer als zugegangen, wenn sie an die in der zentralen Zulassungsevidenz gemäß § 47
  Abs. 4 Kraftfahrgesetz 1967 oder in Fahrzeugzulassungsregistern anderer Staaten als
  Zulassungsbesitzer des Fahrzeuges eingetragene Person unter ihrer dort angeführten Anschrift versandt
  wurde. Ihr wird entsprochen, wenn die Ersatzmaut binnen vier Wochen ab Ausfertigung der Aufforderung
  dem angegebenen Konto gutgeschrieben wird und der Überweisungsauftrag die automationsunterstützt
  lesbare, vollständige und richtige Identifikationsnummer enthält.“
* **§ 19 Abs 5 BStMG** (Auszug): „Kommt es bei einer Verwaltungsübertretung gemäß § 20 sowie § 32 Abs. 1
  zweiter Satz zu keiner Betretung, so sind die Mautaufsichtsorgane befugt, anlässlich einer Kontrolle
  der ordnungsgemäßen Entrichtung der Maut jenes Fahrzeuges, mit dem die Tat begangen wurde, den
  Zulassungsbesitzer mündlich zur Zahlung einer Ersatzmaut aufzufordern, sofern der Verdacht auf
  automatischer Überwachung oder auf dienstlicher Wahrnehmung eines Mautaufsichtsorgans beruht und die
  Tat nicht bereits verjährt ist. Die Aufforderung ist an den Lenker zu richten, der bei der Leistung
  der Ersatzmaut als Vertreter des Zulassungsbesitzers fungiert. Ihr wird entsprochen, wenn der Lenker
  unverzüglich die Ersatzmaut zahlt. […]“
* **§ 19 Abs 6 BStMG:** „Subjektive Rechte des Lenkers und des Zulassungsbesitzers auf mündliche oder
  schriftliche Aufforderungen zur Zahlung einer Ersatzmaut bestehen nicht.“
* **§ 23 Abs 1 BStMG:** „Zulassungsbesitzer haften für die über die Lenker ihres Fahrzeugs wegen
  Übertretung des § 20 Abs. 2 verhängten Geldstrafen und für die Verfahrenskosten zur ungeteilten
  Hand, wenn sie dem Lenker das Fahrzeug selbst oder über Dritte überlassen haben.“
* **§ 23 Abs 2 BStMG:** „Zulassungsbesitzer haben im Strafverfahren gegen den Lenker keine
  Parteistellung; ein gegen den Lenker ergangener Strafbescheid hat für sie keine bindende Wirkung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "BStMG 2002 §20" --gericht Vwgh --text` und `"BStMG 2002 §19"` (Vwgh).
* **Ersatzmaut als Strafaufhebungsgrund** (VwGH Ra 2019/06/0174, 28. April 2022,
  ECLI:AT:VWGH:2022:RA2019060174.L01, wortgleich Ra 2020/06/0134): „Die Entrichtung der in der
  Mautordnung festgesetzten Ersatzmaut gemäß § 20 Abs. 5 BStMG 2002 stellt einen Strafaufhebungsgrund
  dar.“ Der Lenker hat das strafbare Verhalten schon verwirklicht, „bei Bezahlung der Ersatzmaut
  entfällt die Strafbarkeit aber (nachträglich) wieder“. Und: „Das Unterbleiben einer Aufforderung
  gemäß § 19 BStMG 2002 hat die Folge, dass die Frist für die Bezahlung der Ersatzmaut nicht in Gang
  gesetzt wird, womit die Möglichkeit besteht, gegebenenfalls die Ersatzmaut noch im Zuge des
  Strafverfahrens ‚fristgerecht‘ zu bezahlen“. (Der Rechtssatz zitiert § 20 Abs 5 und § 19 in der
  Fassung vor den heutigen Absätzen; der Wortlaut des geltenden § 20 Abs 5 ist derselbe Gedanke.)
* **Zustellung der Aufforderung** (VwGH Ra 2019/06/0174, ECLI:AT:VWGH:2022:RA2019060174.L02 und `.L03`):
  Die Wortfolge „binnen vier Wochen ab Ausfertigung der Aufforderung“ in § 19 Abs 4 bezieht sich nur
  auf die Dauer der Zahlungsfrist; eine nicht rechtswirksame Zustellung des Aufforderungsschreibens
  stellt ein Unterbleiben der Aufforderung dar, die Frist wird nicht in Gang gesetzt, und die
  Ersatzmaut kann noch im Strafverfahren bezahlt werden.
* **Keine Ermahnung, keine Einstellung** (VwGH Ra 2025/06/0122 vom 29. Oktober 2025,
  ECLI:AT:VWGH:2025:RA2025060122.L01; Stammrechtssatz Ra 2024/06/0173 vom 10. Juni 2025): „Beim
  Straftatbestand der Mautprellerei gemäß § 20 BStMG kommt eine Einstellung des Strafverfahrens oder
  eine Ermahnung nicht in Frage“, weil die Bedeutung des geschützten Rechtsgutes nicht gering im Sinne
  des § 33a Abs. 1 VStG ist und nicht alle drei Umstände des § 45 Abs. 1 Z 4 VStG kumulativ vorliegen.
  Ra 2026/06/0105 vom 10. Juli 2026 (ECLI:AT:VWGH:2026:RA2026060105.L01) wiederholt das für § 20 Abs 1
  bis 3 (Strafrahmen jeweils 300 bis 3 000 Euro).
* **Mindeststrafe und Unionsrecht** (VwGH Ra 2026/06/0105, ECLI:AT:VWGH:2026:RA2026060105.L03): Das
  Urteil des EuGH vom 21. November 2024, C-61/23, Ekostroy, betrifft bulgarische Pauschalbeträge ohne
  Individualisierung; die Strafzumessungskriterien des § 19 VStG und die außerordentliche
  Strafmilderung nach § 20 VStG ermöglichen die geforderte individuelle Beurteilung.

## Befunde

* **Ersatzmaut oder Strafe (`zahlung_in_frist_straflos`, `verspaetete_zahlung_strafbar`):** Wer die
  schriftliche Aufforderung nach § 19 Abs 4 (vier Wochen ab Ausfertigung) mit der richtigen
  Identifikationsnummer rechtzeitig bezahlt, ist straflos; eine Gutschrift einen Tag nach Fristende
  heilt nichts mehr, dann bleibt die Strafe von mindestens 300 Euro.
* **Ohne wirksame Aufforderung gibt es keine Frist (`ohne_aufforderung_nie_strafbar_vor_verfahrensende`,
  `unwirksame_aufforderung_zahlung_im_verfahren`):** Nach VwGH läuft die Zahlungsfrist erst mit
  wirksamer Aufforderung; ohne sie kann die Ersatzmaut noch im Strafverfahren gezahlt werden und wirkt
  dann straflos. Das gilt im Modell bis zum Ende des Strafverfahrens (Parameter).
* **Die Ersatzmaut ist billiger als die Mindeststrafe (`ersatzmaut_unter_mindeststrafe`):** Jede
  Mautordnung muss die Ersatzmaut mit höchstens 270 Euro festsetzen, die Mindeststrafe der Mautprellerei
  ist 300 Euro. Das Modell kennt den Betrag der Mautordnung nicht und nimmt ihn als Parameter.
* **Zulassungsbesitzer haften nur für die fahrleistungsabhängige Maut (`haftung_nur_abs2`):** Die
  Haftung für Geldstrafen und Verfahrenskosten nach § 23 Abs 1 gilt nur für Übertretungen nach § 20 Abs 2
  (fahrleistungsabhängige Maut), nicht für die Vignette nach § 20 Abs 1, und nur bei Überlassung.
* **Die Streckenmaut ist Mautprellerei nach Abs 1 (`streckenmaut_wie_abs1`).**
* **Abgekürzte Verfahren (`abgekuerzte_verfahren`):** Mindeststrafe 300 Euro: eine Organstrafverfügung
  (höchstens 90 Euro) ist nie möglich, eine Strafverfügung (bis 600 Euro) bei Feststellung durch
  bildverarbeitende Überwachung schon; eine Anonymverfügung braucht einen durch Verordnung bestimmten
  Tatbestand und ist hier nicht vorgesehen (Annahme: es gibt keine solche Verordnung; im Gesetz steht
  sie nicht).

**Annahmen:** (1) Zahlungsfristen nach § 19 Abs 3 und 4 in ganzen Tagen (14 und 28 Tage); eine
Verschiebung bei Feiertagen oder Wochenenden (§ 33 Abs 2 AVG) ist nicht modelliert, weil das Gesetz
keine Verfahrensfrist, sondern eine Zahlungsfrist nennt; die Frage ist offen. Der letzte Tag der Frist
zählt noch mit. (2) Die Höhe der Ersatzmaut steht in der Mautordnung (nicht im RIS Bundesrecht
abgefragt) und ist ein Parameter mit der Obergrenze 270 Euro (§ 19 Abs 1). (3) Ob die Zahlung richtig
ist (Betrag der Mautordnung, vollständige und richtige Identifikationsnummer), ist ein Parameter.

## Nicht modelliert

* Die Mautordnung selbst, die Zulassung von Zahlungsarten (§ 19 Abs 7), Bescheinigung über die
  mündlich entgegengenommene Ersatzmaut, Verdacht aus automatischer Überwachung und deren
  Datenschutz (§ 19a), der Lenkerauskunftsanspruch (§ 103 Abs 2 KFG, siehe `KFG/Lenkerauskunft`), die Verfolgungsverjährung (dafür
  gilt `VStG/Verjaehrung.lean`; die Aufforderung zur Ersatzmaut ist im Modell keine Verfolgungshandlung).
* Der Zulassungsbesitzer als Mautschuldner, seine Ersatzmaut mit Wirkung für den Lenker und seine Haftung für die
  Strafe des Lenkers (§ 23) stehen in `BStMG/Mautschuldner`.
* § 20 Abs 3 und 4 (Nachweis der Emissionsklasse), § 21 (Informationspflichten) nur mit Strafrahmen,
  Strafzumessung (§ 19 VStG), Kumulation und Zahlungsfristen nach der Mautordnung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BStMG.Mautprellerei

open AustrianLawLean.AVG.Fristen AustrianLawLean.BStMG.Vignette AustrianLawLean.VStG

/-! ## Die Übertretungen und ihr Strafrahmen (§§ 20, 21, 32 Abs 1) -/

/-- Die Verwaltungsübertretungen des 6. Teils. -/
inductive Uebertretung where
  /-- § 20 Abs 1: Benützung ohne ordnungsgemäß entrichtete zeitabhängige Maut. -/
  | abs1
  /-- § 20 Abs 2: Benützung ohne ordnungsgemäß entrichtete fahrleistungsabhängige Maut. -/
  | abs2
  /-- § 20 Abs 3: Emissionsklassen-Nachweis des Zulassungsbesitzers nicht nachgeholt. -/
  | abs3
  /-- § 21: Informations-, Mitwirkungs- und Anhaltepflicht. -/
  | par21
  deriving DecidableEq, Repr

/-- § 20 Abs 1 bis 3 BStMG: 300 bis 3 000 Euro; § 21 BStMG: bis zu 3 000 Euro. (von, bis) in Euro. -/
def strafrahmenEuro : Uebertretung → Nat × Nat
  | .abs1 => (300, 3000)
  | .abs2 => (300, 3000)
  | .abs3 => (300, 3000)
  | .par21 => (0, 3000)

/-- §§ 10, 20 Abs 1 und 2, 32 Abs 1 Satz 2 BStMG: Welche Mautprellerei begeht, wer die Strecke ohne
    ordnungsgemäße Entrichtung benützt? `none`: Auf der Strecke ist keine Maut zu entrichten, also keine
    Mautprellerei (nicht „straflos wegen Ersatzmaut“). -/
def tatbestand : Entrichtung → Option Uebertretung
  | .vignette => some .abs1
  | .streckenmaut => some .abs1
  | .fahrleistung => some .abs2
  | .keine => none

/-- Befund: Die Streckenmaut ist Mautprellerei im Sinn des § 20 Abs 1 (§ 32 Abs 1 Satz 2). -/
theorem streckenmaut_wie_abs1 : tatbestand .streckenmaut = tatbestand .vignette := rfl

/-- Befund: Die Mindeststrafe der Mautprellerei (Abs 1 bis 3) ist 300 Euro, der Höchstbetrag 3 000 Euro. -/
theorem strafrahmen_mautprellerei (u : Uebertretung) (h : u ≠ .par21) :
    strafrahmenEuro u = (300, 3000) := by
  cases u <;> simp_all [strafrahmenEuro]

/-- VwGH Ra 2025/06/0122 (Rechtssatz): Bei der Mautprellerei kommt eine Ermahnung (und Einstellung nach
    § 45 Abs 1 Z 4 VStG) nicht in Frage. Der Rechtssatz betrifft § 20 Abs 1 bis 3; zu § 21 steht im
    Rechtssatz nichts (`none`, nicht „möglich“). -/
def ermahnungMoeglich : Uebertretung → Option Bool
  | .abs1 => some false
  | .abs2 => some false
  | .abs3 => some false
  | .par21 => none

/-! ## Die Ersatzmaut (§ 19) -/

/-- Die Mautordnung, soweit sie hier eine Rolle spielt: der Betrag der Ersatzmaut in Cent samt
    Umsatzsteuer, nach § 19 Abs 1 höchstens 270 Euro. -/
structure Mautordnung where
  /-- Ersatzmaut in Cent. -/
  ersatzmautCent : Nat
  /-- § 19 Abs 1: höchstens 270 Euro. -/
  hoechstens : ersatzmautCent ≤ 27000

/-- Befund: Die Ersatzmaut ist, wie immer die Mautordnung sie festsetzt, niedriger als die Mindeststrafe
    der Mautprellerei von 300 Euro. -/
theorem ersatzmaut_unter_mindeststrafe (m : Mautordnung) :
    m.ersatzmautCent < (strafrahmenEuro .abs1).1 * 100 := by
  have := m.hoechstens
  simp [strafrahmenEuro]
  omega

/-- Die vier Wege der Aufforderung zur Zahlung der Ersatzmaut. -/
inductive Aufforderung where
  /-- § 19 Abs 2: mündlich an den auf frischer Tat betretenen Lenker; zu zahlen unverzüglich. -/
  | muendlichBeiBetretung
  /-- § 19 Abs 3: schriftlich am Fahrzeug hinterlassen; Gutschrift binnen zwei Wochen ab Hinterlassung. -/
  | amFahrzeug
  /-- § 19 Abs 4: schriftlich an den Zulassungsbesitzer; Gutschrift binnen vier Wochen ab Ausfertigung. -/
  | schriftlichAnZulassungsbesitzer
  /-- § 19 Abs 5: mündlich bei einer Kontrolle an den Lenker als Vertreter des Zulassungsbesitzers;
      zu zahlen unverzüglich. -/
  | muendlichAnZulassungsbesitzer
  deriving DecidableEq, Repr

/-- Zahlungsfrist in Tagen: Abs 3 zwei Wochen, Abs 4 vier Wochen; `none`: mündlich, „unverzüglich“
    (Abs 2 und 5). -/
def Aufforderung.fristTage : Aufforderung → Option Nat
  | .muendlichBeiBetretung => none
  | .amFahrzeug => some 14
  | .schriftlichAnZulassungsbesitzer => some 28
  | .muendlichAnZulassungsbesitzer => none

/-- Der Sachverhalt rund um die Ersatzmaut. -/
structure Sachverhalt where
  /-- Die Maut wurde ordnungsgemäß entrichtet (dann keine Mautprellerei). -/
  entrichtet : Bool
  /-- Art der Aufforderung und Tag der Hinterlassung bzw. Ausfertigung, falls eine ergangen ist. -/
  aufforderung : Option (Aufforderung × Tag) := none
  /-- Die Aufforderung ist rechtswirksam ergangen (bei schriftlicher Aufforderung: wirksam zugestellt,
      VwGH Ra 2019/06/0174). Sonst gilt sie als unterblieben. -/
  wirksam : Bool := true
  /-- Tag der Zahlung (bei schriftlicher Aufforderung: der Gutschrift), falls gezahlt wurde. -/
  zahlung : Option Tag := none
  /-- Die Zahlung ist richtig: Betrag der Mautordnung und (bei Abs 3 und 4) vollständige, richtige
      Identifikationsnummer. -/
  zahlungRichtig : Bool := true
  /-- Mündliche Aufforderung: unverzüglich gezahlt (Abs 2, 5). -/
  unverzueglich : Bool := false
  /-- Tag, an dem das Strafverfahren endet, falls es schon beendet ist. -/
  verfahrensende : Option Tag := none
  deriving DecidableEq, Repr

/-- Der Aufforderung wird entsprochen (§ 19 Abs 2 bis 5, § 20 Abs 5). Bei wirksamer schriftlicher
    Aufforderung: richtig gezahlt und gutgeschrieben bis einschließlich zum letzten Tag der Frist. Bei
    wirksamer mündlicher: unverzüglich richtig gezahlt. Ohne wirksame Aufforderung (VwGH): richtig gezahlt
    vor dem Ende des Strafverfahrens. -/
def entsprochen (s : Sachverhalt) : Bool :=
  match s.zahlung with
  | none => false
  | some z =>
    s.zahlungRichtig &&
      (match s.aufforderung with
       | some (a, t) =>
         if s.wirksam then
           match a.fristTage with
           | some d => decide (z ≤ t + d)
           | none => s.unverzueglich
         else (match s.verfahrensende with | some e => decide (z ≤ e) | none => true)
       | none => (match s.verfahrensende with | some e => decide (z ≤ e) | none => true))

/-- Der Stand am Tag `heute`. -/
inductive Ergebnis where
  /-- Die Maut war ordnungsgemäß entrichtet: keine Mautprellerei. -/
  | keineMautprellerei
  /-- Tat begangen, aber straflos wegen der Ersatzmaut (§ 20 Abs 5; Strafaufhebungsgrund). -/
  | straflosDurchErsatzmaut
  /-- Wirksam aufgefordert, noch nicht gezahlt, Frist läuft noch (bis zu diesem Tag). -/
  | fristLaeuft (bis : Tag)
  /-- Keine wirksame Aufforderung, Verfahren läuft: Zahlung der Ersatzmaut bewirkt noch Straflosigkeit. -/
  | nochZahlbarImVerfahren
  /-- Die Tat ist zu bestrafen (Strafrahmen nach § 20). -/
  | strafbar
  deriving DecidableEq, Repr

/-- § 19, § 20 Abs 5 BStMG und VwGH Ra 2019/06/0174: Ergebnis am Tag `heute`. -/
def beurteilung (s : Sachverhalt) (heute : Tag) : Ergebnis :=
  if s.entrichtet then .keineMautprellerei
  else if entsprochen s then .straflosDurchErsatzmaut
  else
    match s.aufforderung with
    | some (a, t) =>
      if s.wirksam then
        match a.fristTage, s.zahlung with
        | some d, none => if heute ≤ t + d then .fristLaeuft (t + d) else .strafbar
        | _, _ => .strafbar
      else if s.verfahrensende.isNone && s.zahlung.isNone then .nochZahlbarImVerfahren else .strafbar
    | none => if s.verfahrensende.isNone && s.zahlung.isNone then .nochZahlbarImVerfahren else .strafbar

/-- Befund: Rechtzeitig (am letzten Tag der Frist) gutgeschrieben und richtig: straflos, an jedem
    Tag danach. -/
theorem zahlung_in_frist_straflos (s : Sachverhalt) (heute t z : Nat)
    (h1 : s.entrichtet = false) (h2 : s.aufforderung = some (.schriftlichAnZulassungsbesitzer, t))
    (h3 : s.wirksam = true) (h4 : s.zahlung = some z) (h5 : s.zahlungRichtig = true)
    (h6 : z ≤ t + 28) : beurteilung s heute = .straflosDurchErsatzmaut := by
  have : entsprochen s = true := by
    simp [entsprochen, h2, h3, h4, h5, Aufforderung.fristTage, h6]
  simp [beurteilung, h1, this]

/-- Befund: Wird bei wirksamer schriftlicher Aufforderung erst nach dem letzten Tag der Frist
    gutgeschrieben, bleibt die Tat strafbar. -/
theorem verspaetete_zahlung_strafbar (s : Sachverhalt) (heute t z : Nat)
    (h1 : s.entrichtet = false) (h2 : s.aufforderung = some (.schriftlichAnZulassungsbesitzer, t))
    (h3 : s.wirksam = true) (h4 : s.zahlung = some z) (h6 : t + 28 < z) :
    beurteilung s heute = .strafbar := by
  have : entsprochen s = false := by
    simp [entsprochen, h2, h3, h4, Aufforderung.fristTage]
    omega
  simp [beurteilung, h1, this, h2, h3, h4, Aufforderung.fristTage]

/-- Befund (VwGH Ra 2019/06/0174): Ohne Aufforderung und
    solange das Strafverfahren läuft und nichts gezahlt ist, steht weder „straflos“ noch „strafbar“
    fest: die Ersatzmaut kann noch gezahlt werden. -/
theorem ohne_aufforderung_nie_strafbar_vor_verfahrensende (s : Sachverhalt) (heute : Tag)
    (h1 : s.entrichtet = false) (h2 : s.aufforderung = none) (h3 : s.zahlung = none)
    (h4 : s.verfahrensende = none) : beurteilung s heute = .nochZahlbarImVerfahren := by
  simp [beurteilung, h1, h2, h3, h4, entsprochen]

/-- Befund (VwGH Ra 2019/06/0174): Wurde die schriftliche Aufforderung nicht wirksam zugestellt, ist
    auch eine Zahlung lange nach Ablauf der „vier Wochen“ noch rechtzeitig, wenn das Strafverfahren
    noch läuft; dagegen nicht mehr, wenn das Verfahren davor geendet hat. -/
theorem unwirksame_aufforderung_zahlung_im_verfahren (s : Sachverhalt) (heute t z : Nat)
    (h1 : s.entrichtet = false) (h2 : s.aufforderung = some (.schriftlichAnZulassungsbesitzer, t))
    (h3 : s.wirksam = false) (h4 : s.zahlung = some z) (h5 : s.zahlungRichtig = true)
    (h6 : s.verfahrensende = none) : beurteilung s heute = .straflosDurchErsatzmaut := by
  have : entsprochen s = true := by simp [entsprochen, h2, h3, h4, h5, h6]
  simp [beurteilung, h1, this]

/-- Befund: Die Frist am Fahrzeug (zwei Wochen) ist kürzer als die schriftliche an den Zulassungsbesitzer
    (vier Wochen); mündlich gibt es keine Tagesfrist. -/
theorem fristen_der_aufforderung :
    Aufforderung.amFahrzeug.fristTage = some 14 ∧
    Aufforderung.schriftlichAnZulassungsbesitzer.fristTage = some 28 ∧
    Aufforderung.muendlichBeiBetretung.fristTage = none ∧
    Aufforderung.muendlichAnZulassungsbesitzer.fristTage = none := by
  decide

/-- Beispiele: alle Ausgänge von `beurteilung`. Aufforderung am Tag 100 (Ausfertigung), vier Wochen bis
    Tag 128. -/
example :
    beurteilung { entrichtet := true } 200 = .keineMautprellerei ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  zahlung := some 128 } 200 = .straflosDurchErsatzmaut ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100) }
      110 = .fristLaeuft 128 ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100) }
      129 = .strafbar ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  zahlung := some 129 } 130 = .strafbar ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  wirksam := false } 300 = .nochZahlbarImVerfahren ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  wirksam := false, verfahrensende := some 250 } 300 = .strafbar ∧
    beurteilung { entrichtet := false, aufforderung := some (.muendlichBeiBetretung, 100),
                  zahlung := some 100, unverzueglich := true } 100 = .straflosDurchErsatzmaut ∧
    beurteilung { entrichtet := false, aufforderung := some (.muendlichBeiBetretung, 100) } 100
      = .strafbar := by
  decide

/-! ## Lenker und Zulassungsbesitzer (§ 19 Abs 4, § 23) -/

/-- § 23 Abs 1 BStMG: Der Zulassungsbesitzer haftet für die über den Lenker verhängte Geldstrafe und die
    Verfahrenskosten zur ungeteilten Hand, nur bei Übertretung des § 20 Abs 2 und nur, wenn er dem Lenker
    das Fahrzeug selbst oder über Dritte überlassen hat. -/
def zulassungsbesitzerHaftet (u : Uebertretung) (ueberlassen : Bool) : Bool :=
  decide (u = .abs2) && ueberlassen

/-- Befund: Für die Vignette (§ 20 Abs 1) haftet der Zulassungsbesitzer nach § 23 nie für die Strafe des
    Lenkers; für die fahrleistungsabhängige Maut nur bei Überlassung. -/
theorem haftung_nur_abs2 (u : Uebertretung) (b : Bool) (h : zulassungsbesitzerHaftet u b = true) :
    u = .abs2 ∧ b = true := by
  simp only [zulassungsbesitzerHaftet, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

/-- Beispiele: beide Ausgänge. -/
example : zulassungsbesitzerHaftet .abs2 true = true ∧ zulassungsbesitzerHaftet .abs2 false = false ∧
    zulassungsbesitzerHaftet .abs1 true = false := by
  decide

/-! ## Das Strafverfahren (Anschluss an `VStG/Strafverfahren.lean`) -/

/-- Befund: Die Mindeststrafe von 300 Euro schließt die Organstrafverfügung (höchstens 90 Euro) aus;
    die Strafverfügung (bis 600 Euro) bei Feststellung durch bildverarbeitende Überwachung ist möglich;
    für die Anonymverfügung fehlt der durch Verordnung bestimmte Tatbestand. -/
theorem abgekuerzte_verfahren :
    Strafverfahren.hoechstbetrag .organstrafverfuegung = some 90 ∧
    (strafrahmenEuro .abs1).1 > 90 ∧
    Strafverfahren.strafverfuegungMoeglich .bildverarbeitendeUeberwachung (strafrahmenEuro .abs1).1
      = true ∧
    Strafverfahren.strafverfuegungMoeglich .bildverarbeitendeUeberwachung 601 = false ∧
    Strafverfahren.anonymverfuegungMoeglich .bildverarbeitendeUeberwachung false
      (strafrahmenEuro .abs1).1 = false := by
  decide

/-- Beispiele für den Strafrahmen im Verfahren: 300 und 3 000 Euro liegen im Rahmen, 299 und 3 001 nicht. -/
example :
    Strafverfahren.imStrafrahmen (strafrahmenEuro .abs1).1 (strafrahmenEuro .abs1).2 300 = true ∧
    Strafverfahren.imStrafrahmen (strafrahmenEuro .abs1).1 (strafrahmenEuro .abs1).2 3000 = true ∧
    Strafverfahren.imStrafrahmen (strafrahmenEuro .abs1).1 (strafrahmenEuro .abs1).2 299 = false ∧
    Strafverfahren.imStrafrahmen (strafrahmenEuro .abs1).1 (strafrahmenEuro .abs1).2 3001 = false := by
  decide

/-- Beispiele: `tatbestand` und `ermahnungMoeglich` erreichen alle Ausgänge. -/
example : tatbestand .vignette = some .abs1 ∧ tatbestand .fahrleistung = some .abs2 ∧
    tatbestand .keine = none ∧ ermahnungMoeglich .abs1 = some false ∧ ermahnungMoeglich .par21 = none := by
  decide

end AustrianLawLean.BStMG.Mautprellerei
