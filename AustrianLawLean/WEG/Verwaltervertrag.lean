import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bestellung und Auflösung des Verwaltungsvertrags (§§ 19, 21 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 19 (`NOR40080379`), § 21 (`NOR40080382`).

Zitate:
* **§ 19 WEG 2002:**
  * § 19 Satz 1: „Die Eigentümergemeinschaft kann eine natürliche oder juristische Person zum Verwalter bestellen.“
  * § 19 Satz 2: „Name und Anschrift des Verwalters sind bei Bestellung durch das Gericht von Amts wegen, sonst auf Grund einer Urkunde über die Bestellung zum Verwalter, sofern die Unterschriften auch nur eines Wohnungseigentümers sowie des Verwalters darauf öffentlich beglaubigt sind, auf Antrag dieses oder eines anderen Wohnungseigentümers oder des Verwalters im Grundbuch ersichtlich zu machen.“
* **§ 21 WEG 2002:**
  * § 21 Abs 1: „Wurde der Verwalter auf unbestimmte Zeit bestellt, so können sowohl die Eigentümergemeinschaft als auch der Verwalter den Verwaltungsvertrag unter Einhaltung einer Frist von drei Monaten zum Ende jeder Abrechnungsperiode (§ 34 Abs. 2) kündigen.“
  * § 21 Abs 2: „Wurde der Verwalter auf bestimmte, mehr als dreijährige Zeit bestellt, so können sowohl die Eigentümergemeinschaft als auch der Verwalter nach Ablauf von drei Jahren den Verwaltungsvertrag ohne Angabe von Gründen unter Einhaltung einer Frist von drei Monaten zum Ende jeder Abrechnungsperiode (§ 34 Abs. 2) kündigen.“
  * § 21 Abs 3: „Im Übrigen kann der Verwaltungsvertrag jederzeit aus wichtigen Gründen von der Eigentümergemeinschaft gekündigt oder bei grober Verletzung der Pflichten des Verwalters auf Antrag eines Wohnungseigentümers vom Gericht aufgelöst werden; bei Auflösung durch das Gericht ist die Wiederbestellung des Verwalters unzulässig.“
  * § 21 Abs 4 Satz 1: „Nach Auflösung des Verwaltungsvertrags durch das Gericht ist die Ersichtlichmachung des Verwalters im Grundbuch von Amts wegen zu löschen.“
  * § 21 Abs 4 Satz 2: „Wird der Verwaltungsvertrag auf andere Art aufgelöst, so ist die Ersichtlichmachung des Verwalters auf Grund einer Urkunde über die Kündigung oder die sonstige Auflösung des Vertrags auf Antrag eines Wohnungseigentümers oder des Verwalters im Grundbuch zu löschen; die Urkunde muss bei Auflösung durch den Verwalter dessen öffentlich beglaubigte Unterschrift, ansonsten die öffentlich beglaubigte Unterschrift eines Wohnungseigentümers tragen.“
  * § 21 Abs 5: „Die Regelungen der vorstehenden Absätze können nicht vertraglich abbedungen werden.“
  * § 21 Abs 6: „Wird ein auf bestimmte Zeit geschlossener Verwaltungsvertrag nach Ablauf der Vertragsdauer stillschweigend verlängert (§ 863 ABGB), so gilt dies als Verlängerung auf unbestimmte Zeit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 19 (18), § 21 (25). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* RS0123757 (§ 19): »Offenkundig der Rechtslage widersprechende Bestellvorgänge verhindern auch nach der neuen Rechtslage die Ersichtlichmachung im Grundbuch«.
* RS0013769 (§ 19, erste Entscheidung 1 Ob 604/80 noch zum ABGB und zum WEG 1975, zuletzt 5 Ob 5/08h): »Nach herrschender Ansicht kann die Bestellung des Verwalters auch vertraglich durch alle einzelnen Miteigentümer, insbes. auch schon in der Gründungsphase der Wohnungseigentumsgemeinschaft, erfolgen.« (im Modell nicht gerechnet; verwendet von der Prüfung Wohnungseigentumsvertrag).
* RS0125809 (§ 21): »Der wirksame Beschluss der Eigentümergemeinschaft auf Kündigung des Verwaltungsvertrags ist als Maßnahme der ordentlichen Verwaltung sofort vollziehbar«.
* RS0125756 (§ 19): »Ab der Bestellung eines neuen Hausverwalters hat sich der frühere Verwalter jeglicher Tätigkeit zu enthalten.«
* RS0118530 (§ 21 Abs 3, zu § 13a WEG 1975): »setzt grundsätzlich dessen vorherige Bestellung voraus.«
* RS0083249 (§ 21 Abs 3, zu § 15 WEG 1975): »Dabei muss es sich um Gründe handeln, die nach allgemeiner Verkehrsauffassung so gewichtig sind, dass die Wahrnehmung der Interessen der Wohnungseigentümer nicht mehr gesichert ist.« (Wertung).
* RS0111893 (§ 21 Abs 3): »lässt sich immer nur nach den Umständen des Einzelfalls beurteilen« (Wertung).
* RS0111894 (§ 21 Abs 3): »können bei einer Gesamtschau seine Abberufung rechtfertigen.« (Wertung).
* RS0042763 (§ 21 Abs 3): »bietet wegen des dabei gebrauchten unbestimmten Gesetzesbegriffes "grob" einen gewissen Beurteilungsspielraum.« (Wertung).
* RS0110501 (§ 19): »Eintragungsgrundlage für die Ersichtlichmachung des Verwalters im Grundbuch ist der Bestellungsbeschluss.« (Eingabe ‚Urkunde‘).

Nicht übernommen:
* RS0106051 (Bestellung und Abberufung als Mehrheitsangelegenheit nach § 14 WEG 1975): betrifft die Willensbildung.
* RS0110934 (Auftragsverhältnis zur Gemeinschaft, § 1014 ABGB): betrifft Aufwandersatz, nicht Bestellung oder Kündigung.
* RS0013394 (Selbstverwaltung als Normalfall): Grundsatzaussage.
* RS0105715 (vorläufiger Verwalter, § 26 WEG 1975): altes Verfahren.
* RS0122296 (Vertretung): bei § 18 (Modul Eigentuemergemeinschaft) gerechnet.
* RS0131687 (§ 38 UGB beim Verwalterwechsel): Unternehmensrecht.
* RS0108767, RS0110769 (Parteistellung des Verwalters bei Anfechtung, WEG 1975): Verfahren.
* RS0123023 (Stimmrecht eines Miteigentümer-Verwalters): betrifft § 24 Abs 3.
* RS0107883 (Vorgehen gegen faktisch Handelnde, § 26 WEG 1975): altes Recht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 21 Abs 2: ‚nach Ablauf von drei Jahren‘ kann auf die Erklärung oder auf das Ende bezogen werden; das Modell führt beide Lesarten. Lesart zur
  Zählung: Der Beginn ist der erste Vertragstag; die drei Jahre enden mit Ablauf des Vortags des dritten Jahrestags, bei Beginn am 29. 2. mit
  Ablauf des 28. 2. (vgl. § 902 Abs 2 ABGB).
* § 21 Abs 1 und 2: ‚unter Einhaltung einer Frist von drei Monaten zum Ende‘ ist zurückberechnet; liegt der letzte Tag auf einem freien Tag, ist offen.

## Befunde

* **Beglaubigungen beider (`ersichtlichmachung_verwalter_beispiele`).**
* **Drei Monate zum Ende der Abrechnungsperiode (`Verwaltervertrag.frist_beispiele`).**
* **Mehr als dreijährig befristet (`Verwaltervertrag.kuendigung_beispiele`):** Die Kündigung ohne Gründe setzt den Dreijahresablauf voraus; bis drei Jahre nennt der Text nur die außerordentliche Auflösung.
* **Richtige Unterschrift (`Verwaltervertrag.loeschung_beispiele`).**
* **Stillschweigend verlängert (`Verwaltervertrag.verlaengerung_beispiele`).**

**Annahmen:** Der Vertragsbeginn ist der erste Vertragstag. Das Ende der Abrechnungsperiode (§ 34 Abs 2) ist Eingabe; der letzte Zugang am Monatsende ist der Monatsletzte drei Monate davor. Mehr als dreijährig heißt mehr als 36 Monate.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 89 Mutanten, 80 gültig, 79 getötet, 1 überlebt, 9 ungültig. Der Überlebende vertauscht die Operanden von ‚und‘ (gleichwertig). Die Prüfung der Kündigungsfrist hat keinen gültigen Werkzeug-Mutanten, ein von Hand gesetzter Mutant bricht.

## Nicht modelliert

* Die Gründe im Einzelnen (Wertung) und das Verfahren des Gerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 21 WEG 2002, OGH RS0123757, RS0013769, RS0125809, RS0125756, RS0083249 | `ersichtlichmachung_verwalter_beispiele`, `Verwaltervertrag.frist_beispiele`, `Verwaltervertrag.kuendigung_beispiele`, `Verwaltervertrag.loeschung_beispiele`, `Verwaltervertrag.verlaengerung_beispiele`

namespace AustrianLawLean.WEG.Verwaltervertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion Ende kalender2026)

/-! ## § 19: Bestellung des Verwalters -/

/-- Wer zum Verwalter bestellt werden soll. -/
inductive Personenart where
  | natuerlich
  | juristisch
  | andere
  deriving DecidableEq, Repr

/-- § 19 Satz 1: Die Eigentümergemeinschaft kann eine natürliche oder juristische Person bestellen.

    @key p19/t1/satz1 -/
def bestellbar (p : Personenart) : Wertung :=
  match p with
  | .natuerlich | .juristisch => .ja
  | .andere => .offen

/-- Natürliche und juristische Personen: ja; sonst sagt der Satz nichts. -/
theorem bestellbar_beispiele :
    bestellbar .natuerlich = .ja ∧ bestellbar .juristisch = .ja ∧ bestellbar .andere = .offen := by decide

/-- Wie die Bestellung zustande kam. -/
structure Bestellung19 where
  /-- Bestellung durch das Gericht. -/
  durchGericht : Bool
  /-- Eine Urkunde über die Bestellung liegt vor. -/
  urkunde : Bool
  /-- Die Unterschrift auch nur eines Wohnungseigentümers ist öffentlich beglaubigt. -/
  unterschriftEigentuemerBeglaubigt : Bool
  /-- Die Unterschrift des Verwalters ist öffentlich beglaubigt. -/
  unterschriftVerwalterBeglaubigt : Bool
  /-- Die Urkunde stellt dar, wie und wann bestellt wurde (RS0123757). -/
  artUndZeitpunktDargestellt : Bool
  /-- Der Bestellvorgang widerspricht offenkundig der Rechtslage (RS0123757). -/
  offenkundigRechtswidrig : Bool

/-- Wie der Name des Verwalters ins Grundbuch kommt. -/
inductive Grundbuchweg19 where
  | vonAmtsWegen
  | aufAntrag
  | nicht
  deriving DecidableEq, Repr

/-- § 19 Satz 2 mit RS0123757: Name und Anschrift sind bei Bestellung durch das Gericht von Amts wegen ersichtlich zu machen, sonst auf Grund der
    Urkunde mit beglaubigten Unterschriften eines Wohnungseigentümers und des Verwalters auf Antrag.

    @key p19/t1/satz2 -/
def ersichtlichmachung (b : Bestellung19) : Grundbuchweg19 :=
  if b.durchGericht then .vonAmtsWegen
  else if b.urkunde && b.unterschriftEigentuemerBeglaubigt && b.unterschriftVerwalterBeglaubigt && b.artUndZeitpunktDargestellt &&
      !b.offenkundigRechtswidrig then .aufAntrag
  else .nicht

/-- Musterurkunde. -/
def musterBestellung : Bestellung19 :=
  { durchGericht := false, urkunde := true, unterschriftEigentuemerBeglaubigt := true, unterschriftVerwalterBeglaubigt := true,
    artUndZeitpunktDargestellt := true, offenkundigRechtswidrig := false }

/-- Jede Voraussetzung ist nötig; das Gericht macht von Amts wegen ersichtlich. -/
theorem ersichtlichmachung_verwalter_beispiele :
    ersichtlichmachung musterBestellung = .aufAntrag ∧ ersichtlichmachung { musterBestellung with durchGericht := true, urkunde := false } = .vonAmtsWegen ∧
    ersichtlichmachung { musterBestellung with urkunde := false } = .nicht ∧
    ersichtlichmachung { musterBestellung with unterschriftEigentuemerBeglaubigt := false } = .nicht ∧
    ersichtlichmachung { musterBestellung with unterschriftVerwalterBeglaubigt := false } = .nicht ∧
    ersichtlichmachung { musterBestellung with artUndZeitpunktDargestellt := false } = .nicht ∧
    ersichtlichmachung { musterBestellung with offenkundigRechtswidrig := true } = .nicht := by decide

/-! ## § 21: Kündigung und Auflösung -/

/-- Der letzte Tag, an dem die Erklärung zugehen kann, damit drei Monate vor dem Ende der Abrechnungsperiode liegen (ohne Verschiebung): am
    Monatsende der letzte Tag des dritten Monats davor, sonst derselbe Tag. -/
def letzterZugang (periodenEnde : Datum) : Datum :=
  let v := Datum.plusMonate ⟨periodenEnde.jahr - 1, periodenEnde.monat, periodenEnde.tag⟩ 9
  if periodenEnde.tag = Datum.tageImMonat periodenEnde.jahr periodenEnde.monat then
    ⟨v.jahr, v.monat, Datum.tageImMonat v.jahr v.monat⟩
  else v

/-- Zum 31. 12. ist der 30. 9. der letzte Tag, zum 30. 6. der 31. 3., zum 28. 2. der 30. 11., zum 15. 5. der 15. 2. -/
theorem letzter_zugang_beispiele :
    letzterZugang ⟨2026, 12, 31⟩ = ⟨2026, 9, 30⟩ ∧ letzterZugang ⟨2026, 6, 30⟩ = ⟨2026, 3, 31⟩ ∧
    letzterZugang ⟨2027, 2, 28⟩ = ⟨2026, 11, 30⟩ ∧ letzterZugang ⟨2026, 5, 15⟩ = ⟨2026, 2, 15⟩ ∧
    letzterZugang ⟨2026, 8, 31⟩ = ⟨2026, 5, 31⟩ := by decide

/-- § 21 Abs 1 und 2: Ist die Kündigung zum Ende der Abrechnungsperiode unter Einhaltung der drei Monate rechtzeitig? Die Frist ist zurückberechnet:
    Fällt der letzte Tag auf einen freien Tag, ist zwischen ihm und dem vorangehenden Werktag offen. -/
def fristEingehalten (k : Fristkalender) (zugang periodenEnde : Datum) : Wertung :=
  (Fristfunktion.rueckwaerts.ende k (Datum.toTag (letzterZugang periodenEnde))).rechtzeitig (Datum.toTag zugang)

/-- Zum 31. 12. 2026: am 30. 9. (Mittwoch) rechtzeitig, am 1. 10. zu spät. Zum 31. 8. 2026: der letzte Tag 31. 5. ist ein Sonntag, der 30. 5. ein
    Samstag (dort kein freier Tag des Rückwärtsrechnens): bis 30. 5. ja, am 31. 5. offen, ab 1. 6. nein. -/
theorem frist_beispiele :
    fristEingehalten kalender2026 ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧
    fristEingehalten kalender2026 ⟨2026, 10, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    fristEingehalten kalender2026 ⟨2026, 5, 30⟩ ⟨2026, 8, 31⟩ = .ja ∧
    fristEingehalten kalender2026 ⟨2026, 5, 31⟩ ⟨2026, 8, 31⟩ = .offen ∧
    fristEingehalten kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 8, 31⟩ = .nein := by decide +kernel

/-- Die Art der Bestellung des Verwalters. -/
inductive Laufzeit where
  | unbestimmt
  /-- Auf bestimmte Zeit, mit Beginn und Dauer in Monaten. -/
  | bestimmt (beginn : Datum) (dauerMonate : Nat)
  deriving DecidableEq, Repr

/-- Ob die drei Jahre bei Abs 2 auf die Erklärung oder auf das Ende der Vertragszeit bezogen werden: Der Text („nach Ablauf von drei Jahren den
    Verwaltungsvertrag … kündigen“) lässt das offen. -/
inductive Dreijahresbezug where
  | erklaerung
  | wirkung
  | offen
  deriving DecidableEq, Repr

/-- Der letzte Tag der drei Jahre, wenn `beginn` der erste Vertragstag ist (Lesart, vgl. § 902 Abs 2 ABGB): der Vortag des dritten Jahrestags; fehlt
    der Tag im Zieljahr (29. 2.), dessen Monatsletzter. -/
def letzterTagDerDreiJahre (beginn : Datum) : Datum :=
  let j := Datum.plusJahre beginn 3
  if j.tag = beginn.tag then Datum.vortag j else j

/-- Beginn 1. 1. 2024: letzter Tag 31. 12. 2026; 15. 3.: 14. 3.; 29. 2. 2024 und 1. 3. 2024: 28. 2. 2027; 1. 3. 2025: 29. 2. 2028. -/
theorem letzter_tag_der_drei_jahre_beispiele :
    letzterTagDerDreiJahre ⟨2024, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧ letzterTagDerDreiJahre ⟨2024, 3, 15⟩ = ⟨2027, 3, 14⟩ ∧
    letzterTagDerDreiJahre ⟨2024, 2, 29⟩ = ⟨2027, 2, 28⟩ ∧ letzterTagDerDreiJahre ⟨2024, 3, 1⟩ = ⟨2027, 2, 28⟩ ∧
    letzterTagDerDreiJahre ⟨2025, 3, 1⟩ = ⟨2028, 2, 29⟩ := by decide

/-- Beide Lesarten; fallen sie zusammen, steht das Ergebnis fest. Die Erklärung muss nach dem letzten Tag der drei Jahre liegen, das Periodenende
    darf auf ihn fallen. -/
def dreiJahreUm (b : Dreijahresbezug) (beginn erklaerung periodenEnde : Datum) : Wertung :=
  let e := Datum.lt (letzterTagDerDreiJahre beginn) erklaerung
  let w := Datum.le (letzterTagDerDreiJahre beginn) periodenEnde
  match b with
  | .erklaerung => Wertung.ofBool e
  | .wirkung => Wertung.ofBool w
  | .offen => if e && w then .ja else if !e && !w then .nein else .offen

/-- Beginn 1. 1. 2024: Zum 31. 12. 2026 kann gekündigt werden, zum 30. 12. 2026 nicht; erklärt werden kann ab 1. 1. 2027. Ebenso bei Beginn mitten
    im Monat (15. 3. 2024) und am 29. 2. 2024. -/
theorem drei_jahre_grenze :
    dreiJahreUm .wirkung ⟨2024, 1, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧
    dreiJahreUm .wirkung ⟨2024, 1, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 12, 30⟩ = .nein ∧
    dreiJahreUm .erklaerung ⟨2024, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = .nein ∧
    dreiJahreUm .erklaerung ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = .ja ∧
    dreiJahreUm .wirkung ⟨2024, 3, 15⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 14⟩ = .ja ∧
    dreiJahreUm .wirkung ⟨2024, 3, 15⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 13⟩ = .nein ∧
    dreiJahreUm .wirkung ⟨2024, 2, 29⟩ ⟨2026, 9, 1⟩ ⟨2027, 2, 28⟩ = .ja ∧
    dreiJahreUm .wirkung ⟨2024, 2, 29⟩ ⟨2026, 9, 1⟩ ⟨2027, 2, 27⟩ = .nein ∧
    dreiJahreUm .erklaerung ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ ⟨2027, 12, 31⟩ = .nein ∧
    dreiJahreUm .erklaerung ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ ⟨2027, 12, 31⟩ = .ja ∧
    dreiJahreUm .offen ⟨2024, 1, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .offen ∧
    dreiJahreUm .offen ⟨2024, 1, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 12, 30⟩ = .nein ∧
    dreiJahreUm .offen ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = .ja := by decide +kernel

/-- Ergebnis der ordentlichen Kündigung. -/
inductive Kuendigung21 where
  /-- Kündigung zum Ende der Abrechnungsperiode möglich. -/
  | wirksam
  /-- Verfristet oder vor Ablauf der drei Jahre. -/
  | nichtWirksam
  /-- Ob Frist oder Dreijahresablauf gewahrt sind, steht nicht fest. -/
  | offen
  /-- § 21 Abs 1 und 2 nennen die Laufzeit nicht (befristet bis drei Jahre). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2: Unbefristet bestellt: sowohl die Gemeinschaft als auch der Verwalter können mit drei Monaten Frist zum Ende jeder
    Abrechnungsperiode kündigen; befristet mehr als dreijährig: nach drei Jahren ebenso, ohne Gründe.

    @key p21/abs1
    @key p21/abs2 -/
def ordentlicheKuendigung (k : Fristkalender) (b : Dreijahresbezug) (l : Laufzeit) (zugang periodenEnde : Datum) : Kuendigung21 :=
  let f := fristEingehalten k zugang periodenEnde
  let aus : Wertung → Kuendigung21 := fun w => match w with | .ja => .wirksam | .nein => .nichtWirksam | .offen => .offen
  match l with
  | .unbestimmt => aus f
  | .bestimmt beginn dauer =>
    if 36 < dauer then aus (Wertung.und f (dreiJahreUm b beginn zugang periodenEnde)) else .nichtGeregelt

/-- Unbefristet: nur die Frist. Befristet auf 60 Monate seit 1. 1. 2024, Erklärung am 30. 9. 2026: für die Erklärungslesart zu früh, für die
    Wirkungslesart fällt das Periodenende 31. 12. 2026 auf den letzten Tag der drei Jahre (offen), der 30. 12. 2026 liegt davor. 36 Monate: nicht
    geregelt. -/
theorem kuendigung_beispiele :
    ordentlicheKuendigung kalender2026 .offen .unbestimmt ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .wirksam ∧
    ordentlicheKuendigung kalender2026 .offen .unbestimmt ⟨2026, 10, 1⟩ ⟨2026, 12, 31⟩ = .nichtWirksam ∧
    ordentlicheKuendigung kalender2026 .offen (.bestimmt ⟨2024, 1, 1⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .offen ∧
    ordentlicheKuendigung kalender2026 .wirkung (.bestimmt ⟨2024, 1, 1⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .wirksam ∧
    ordentlicheKuendigung kalender2026 .offen (.bestimmt ⟨2024, 1, 1⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 30⟩ = .nichtWirksam ∧
    ordentlicheKuendigung kalender2026 .offen (.bestimmt ⟨2023, 1, 1⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .wirksam ∧
    ordentlicheKuendigung kalender2026 .offen (.bestimmt ⟨2023, 12, 15⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .offen ∧
    ordentlicheKuendigung kalender2026 .erklaerung (.bestimmt ⟨2023, 12, 15⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .nichtWirksam ∧
    ordentlicheKuendigung kalender2026 .wirkung (.bestimmt ⟨2023, 12, 15⟩ 60) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .wirksam ∧
    ordentlicheKuendigung kalender2026 .offen (.bestimmt ⟨2023, 1, 1⟩ 37) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .wirksam ∧
    ordentlicheKuendigung kalender2026 .offen (.bestimmt ⟨2023, 1, 1⟩ 36) ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .nichtGeregelt := by
  decide +kernel

/-- Wer außerordentlich auflöst. -/
inductive Weg21 where
  /-- Kündigung der Eigentümergemeinschaft aus wichtigen Gründen. -/
  | gemeinschaft (wichtigeGruende : Wertung)
  /-- Auflösung durch das Gericht auf Antrag eines Wohnungseigentümers bei grober Pflichtverletzung. -/
  | gericht (antragEinesEigentuemers : Bool) (verwalterBestellt : Bool) (grobePflichtverletzung : Wertung)
  deriving DecidableEq, Repr

/-- § 21 Abs 3 erster Halbsatz: Die Gemeinschaft kann jederzeit aus wichtigen Gründen kündigen; das Gericht auf Antrag eines Wohnungseigentümers bei
    grober Verletzung der Pflichten auflösen (RS0118530: setzt die Bestellung voraus; RS0083249, RS0111893, RS0111894, RS0042763: Wertungen).

    @key p21/abs3 -/
def aufloesungMoeglich : Weg21 → Wertung
  | .gemeinschaft w => w
  | .gericht antrag bestellt grob => if antrag && bestellt then grob else .offen

/-- Die Kündigung der Gemeinschaft hängt an den wichtigen Gründen; die gerichtliche Auflösung an Antrag, Bestellung und grober Verletzung. -/
theorem aufloesung_beispiele :
    aufloesungMoeglich (.gemeinschaft .ja) = .ja ∧ aufloesungMoeglich (.gemeinschaft .nein) = .nein ∧
    aufloesungMoeglich (.gericht true true .ja) = .ja ∧ aufloesungMoeglich (.gericht true true .nein) = .nein ∧
    aufloesungMoeglich (.gericht false true .ja) = .offen ∧ aufloesungMoeglich (.gericht true false .ja) = .offen := by decide

/-- § 21 Abs 3 zweiter Halbsatz: Nach Auflösung durch das Gericht ist die Wiederbestellung unzulässig; sonst sagt er nichts. -/
def wiederbestellung (gerichtlichAufgeloest : Bool) : Wertung :=
  if gerichtlichAufgeloest then .nein else .offen

/-- Nur die gerichtliche Auflösung sperrt. -/
theorem wiederbestellung_beispiele : wiederbestellung true = .nein ∧ wiederbestellung false = .offen := by decide

/-- Wie der Vertrag endete. -/
inductive Ende21 where
  /-- Durch das Gericht aufgelöst. -/
  | gerichtlich
  /-- Kündigung oder sonstige Auflösung durch den Verwalter. -/
  | durchVerwalter
  /-- Kündigung oder sonstige Auflösung auf andere Art. -/
  | sonstWie
  deriving DecidableEq, Repr

/-- Wie die Ersichtlichmachung gelöscht wird. -/
inductive Loeschung where
  | vonAmtsWegen
  /-- Auf Antrag eines Wohnungseigentümers oder des Verwalters. -/
  | aufAntrag
  | nicht
  deriving DecidableEq, Repr

/-- § 21 Abs 4: Nach gerichtlicher Auflösung von Amts wegen; sonst auf Antrag, wenn die Urkunde über die Auflösung die richtige beglaubigte Unterschrift
    trägt: die des Verwalters bei Auflösung durch ihn, sonst die eines Wohnungseigentümers.

    @key p21/abs4/satz1
    @key p21/abs4/satz2 -/
def loeschung (e : Ende21) (urkunde unterschriftVerwalter unterschriftEigentuemer : Bool) : Loeschung :=
  match e with
  | .gerichtlich => .vonAmtsWegen
  | .durchVerwalter => if urkunde && unterschriftVerwalter then .aufAntrag else .nicht
  | .sonstWie => if urkunde && unterschriftEigentuemer then .aufAntrag else .nicht

/-- Die Unterschrift muss die des richtigen Teils sein; ohne Urkunde nicht; bei gerichtlicher Auflösung ohne alles. -/
theorem loeschung_beispiele :
    loeschung .gerichtlich false false false = .vonAmtsWegen ∧ loeschung .durchVerwalter true true false = .aufAntrag ∧
    loeschung .durchVerwalter true false true = .nicht ∧ loeschung .sonstWie true false true = .aufAntrag ∧
    loeschung .sonstWie true true false = .nicht ∧ loeschung .durchVerwalter false true true = .nicht ∧
    loeschung .sonstWie false true true = .nicht := by decide

/-- § 21 Abs 5: Eine vertragliche Abweichung von den Abs 1 bis 4 bindet nicht („können nicht vertraglich abbedungen werden“); ob die Klausel abweicht, ist
    Eingabe.

    @key p21/abs5 -/
def klauselBindet (betrifftAbs1Bis4 weichtAb : Bool) : Wertung :=
  if betrifftAbs1Bis4 && weichtAb then .nein else .offen

/-- Die Abweichung von Abs 1 bis 4 bindet nicht; anderes sagt Abs 5 nicht. -/
theorem klausel_beispiele :
    klauselBindet true true = .nein ∧ klauselBindet true false = .offen ∧ klauselBindet false true = .offen := by decide

/-- § 21 Abs 6: Wird der befristete Vertrag nach Ablauf stillschweigend verlängert (§ 863 ABGB, Wertung), gilt er als auf unbestimmte Zeit verlängert.

    @key p21/abs6 -/
def nachStillschweigenderVerlaengerung (l : Laufzeit) (abgelaufen : Bool) (stillschweigend : Wertung) : Option Laufzeit :=
  match l, abgelaufen, stillschweigend with
  | .bestimmt .., true, .ja => some .unbestimmt
  | .bestimmt .., true, .offen => none
  | _, _, _ => some l

/-- Nur der abgelaufene befristete Vertrag mit stillschweigender Verlängerung wird unbefristet; ist sie offen, ist auch die Laufzeit offen. -/
theorem verlaengerung_beispiele :
    nachStillschweigenderVerlaengerung (.bestimmt ⟨2020, 1, 1⟩ 36) true .ja = some .unbestimmt ∧
    nachStillschweigenderVerlaengerung (.bestimmt ⟨2020, 1, 1⟩ 36) true .offen = none ∧
    nachStillschweigenderVerlaengerung (.bestimmt ⟨2020, 1, 1⟩ 36) true .nein = some (.bestimmt ⟨2020, 1, 1⟩ 36) ∧
    nachStillschweigenderVerlaengerung (.bestimmt ⟨2020, 1, 1⟩ 36) false .ja = some (.bestimmt ⟨2020, 1, 1⟩ 36) ∧
    nachStillschweigenderVerlaengerung .unbestimmt true .ja = some .unbestimmt := by decide

/-- Die Lage der Kündigung nach dem Beschluss der Gemeinschaft (RS0125809). -/
inductive Beschlusslage where
  /-- Vorläufig rechtswirksam; die Anfechtung ist noch offen. -/
  | vorlaeufig
  /-- Bestandskräftig. -/
  | endgueltig
  /-- Die Anfechtung hat mit Wirkung ex tunc Erfolg. -/
  | unwirksam
  deriving DecidableEq, Repr

/-- RS0125809: Der wirksame Kündigungsbeschluss ist sofort vollziehbar, auflösend bedingt durch eine erfolgreiche Anfechtung.
    `anfechtung`: `none`, solange offen; `some true`, wenn sie Erfolg hatte, `some false`, wenn sie versäumt oder rechtskräftig gescheitert ist. -/
def beschlusslage (anfechtung : Option Bool) : Beschlusslage :=
  match anfechtung with
  | none => .vorlaeufig
  | some true => .unwirksam
  | some false => .endgueltig

/-- Die drei Lagen. -/
theorem beschlusslage_beispiele :
    beschlusslage none = .vorlaeufig ∧ beschlusslage (some true) = .unwirksam ∧ beschlusslage (some false) = .endgueltig := by decide

/-- RS0125756: Nach Wirksamwerden der Kündigung hat der frühere Verwalter nur bis zur Bestellung eines neuen weiter tätig zu sein (§ 1025 ABGB). -/
def fortsetzungspflicht (kuendigungWirksam neuerVerwalterBestellt : Bool) : Option Bool :=
  if kuendigungWirksam then some (!neuerVerwalterBestellt) else none

/-- Mit neuem Verwalter endet die Pflicht; ohne wirksame Kündigung stellt sich die Frage nicht (`none`). -/
theorem fortsetzung_beispiele :
    fortsetzungspflicht true false = some true ∧ fortsetzungspflicht true true = some false ∧ fortsetzungspflicht false false = none := by decide

end AustrianLawLean.WEG.Verwaltervertrag
