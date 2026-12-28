import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rehabilitationsgeld (§§ 143a bis 143c ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 143a (`NOR40206241`), § 143b
(`NOR40147038`), § 143c (`NOR40211070`); § 255b (`NOR40206242`) und § 669 (`NOR40196122`, Abs 5) nur als Voraussetzung. Das Modell
antwortet ab 1. Jänner 2015 (seit dieser Fassung ‚ab dem Stichtag (§ 223 Abs. 2)‘); für 2014 gilt `offen`, vor 2014 gab es die Leistung
nicht.

Zitate:
* **§ 143a Abs 1 Satz 1 ASVG:** „Personen, für die auf Antrag bescheidmäßig festgestellt wurde, dass die Anspruchsvoraussetzungen nach
  § 255b (§ 273b, § 280b) erfüllt sind, haben ab dem Stichtag (§ 223 Abs. 2) für die Dauer der vorübergehenden Invalidität
  (Berufsunfähigkeit) Anspruch auf Rehabilitationsgeld.“
* **§ 143a Abs 1 Satz 2 ASVG:** „jedenfalls aber nach Ablauf eines Jahres nach der Zuerkennung des Rehabilitationsgeldes oder der
  letzten Begutachtung, im Rahmen des Case Managements zu überprüfen,“
* **§ 143a Abs 2 ASVG:** „Das Rehabilitationsgeld gebührt im Ausmaß des Krankengeldes nach § 141 Abs. 1 und ab dem 43. Tag im Ausmaß des
  erhöhten Krankengeldes nach § 141 Abs. 2,“ „Jedenfalls gebührt es jedoch in der Höhe des Richtsatzes nach § 293 Abs. 1 lit. a sublit.
  bb.“ „Die Erhöhung bis zu diesem Richtsatz ist nur zu gewähren, so lange die das Rehabilitationsgeld beziehende Person ihren
  rechtmäßigen, gewöhnlichen Aufenthalt im Inland hat.“
* **§ 143a Abs 4 Satz 1 ASVG:** „Trifft der Anspruch auf Rehabilitationsgeld mit einem Anspruch auf Erwerbseinkommen, das den Betrag nach
  § 5 Abs. 2 übersteigt, zusammen, so gebührt ein Teilrehabilitationsgeld,“
* **§ 143a Abs 5 ASVG:** „so kann der Krankenversicherungsträger verfügen, dass das Rehabilitationsgeld auf Dauer oder für eine bestimmte
  Zeit zur Gänze oder teilweise ruht, wenn die versicherte Person vorher auf die Folgen ihres Verhaltens schriftlich hingewiesen worden
  ist.“
* **§ 255b ASVG:** „wenn vorübergehende Invalidität voraussichtlich im Ausmaß von zumindest sechs Monaten und die Voraussetzungen nach
  § 254 Abs. 1 Z 2 bis 4 vorliegen.“
* **§ 669 Abs 5 ASVG:** „Auf Personen, die das 50. Lebensjahr bereits vor dem 1. Jänner 2014 vollendet haben,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §143a‘: 10 Treffer, alle gelesen; ‚ASVG §143b‘ und ‚§143c‘: je 0 Treffer). VwGH und
VfGH nicht abgefragt.
* **OGH RS0131769** (`ECLI:AT:OGH0002:2017:RS0131769`): »Übersteigt das Rehabilitationsgeld den Richtsatz, bleibt es – zum Unterschied zu den jährlich valorisierten Pensionen – mangels einer gesetzlichen Anordnung unverändert, auch wenn es mehrere Jahre bezogen werden sollte.«
* **OGH RS0133427** (`ECLI:AT:OGH0002:2020:RS0133427`): »Haben zuletzt zwei Beschäftigungsverhältnisse parallel nebeneinander bestanden und sind zu Ende gegangen, stellen beide zusammen die „letzte Erwerbstätigkeit“ iSd § 143a Abs 2 Satz 1 ASVG dar«
* **OGH RS0133345** (`ECLI:AT:OGH0002:2020:RS0133345`): »§ 143a Abs 3 Satz 1 ASVG ist dahin zu verstehen, dass bei Gewährung einer Urlaubsersatzleistung im Fall der Auflösung des Arbeitsverhältnisses während des Bezugs von Rehabilitationsgeld der Anspruch auf Rehabilitationsgeld während des der Urlaubsersatzleistung entsprechenden darauf entfallenden Zeitraums zur Gänze ruht.«
* **OGH RS0130706** (`ECLI:AT:OGH0002:2016:RS0130706`): »Rehabilitationsgeld gebührt bereits ab Vorliegen der vorübergehenden Invalidität (Berufsunfähigkeit), ohne dass dabei auf das in der Pensionsversicherung geltende Stichtagsprinzip Bedacht zu nehmen wäre.« (Zur Fassung vor dem 1. Jänner 2015, 10 ObS 142/15b; die Entscheidung sagt, die von der beklagten Partei angeführte Fassung mit dem Stichtag sei erst mit 1. Jänner 2015 in Kraft gesetzt worden.)
* **OGH RS0131281** (`ECLI:AT:OGH0002:2017:RS0131281`): »Das Rehabilitationsgeld nach § 143a ASVG ist eine Geldleistung iSd Art 1 Abs 1 Z 9 bzw Art 5 des Abkommens zwischen der Republik Österreich und Bosnien und Herzegowina über soziale Sicherheit.«
* **EuGH C-135/19** (Pensionsversicherungsanstalt gegen CW): Das Rehabilitationsgeld ‚stellt eine Leistung bei Krankheit im Sinne von
  Art. 3 Abs. 1 Buchst. a der Verordnung (EG) Nr. 883/2004‘ dar. Die Verordnung steht danach nicht entgegen, wenn Österreich die
  Leistung einer Person versagt, die nicht mehr in Österreich versichert ist und in einen anderen Mitgliedstaat gezogen ist, wo sie
  gearbeitet und den größten Teil ihrer Versicherungszeiten erworben hat (Sinngemäße Wiedergabe des zweiten Spruchteils.).

## Befunde

* **Jahrgang (`asvg_rehageld_jahrgang`):** Wer das 50. Lebensjahr vor dem 1. Jänner 2014 vollendet hat, bleibt beim alten Recht; das
  Rehabilitationsgeld ist für später Geborene (ab 1964).
* **Mindestbetrag (`asvg_mindestbetrag_nur_inland`):** Die Aufstockung auf den Richtsatz gibt es nur bei rechtmäßigem, gewöhnlichem
  Aufenthalt in Österreich; darüber bleibt das Geld unverändert (RS0131769), darunter fällt die Aufstockung weg.

## Annahmen und Lesarten

* Wer am 1. Jänner 1964 geboren ist, vollendet das 50. Lebensjahr je nach Zählweise am 31. Dezember 2013 oder am 1. Jänner 2014: `offen`.
* Die Jahresfrist für die Überprüfung beginnt mit der Zuerkennung oder der letzten Begutachtung; das Modell rechnet ein Kalenderjahr.
* Ob vorübergehende Invalidität andauert, ist Bewertung.
* Höhe des Teilrehabilitationsgeldes (§ 254 Abs 7 sinngemäß) und Bemessungsgrundlage sind nicht gerechnet.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p669/abs1: Inkrafttreten der Novelle BGBl I Nr 3/2013; die Zeitgrenzen stehen in `anspruch`.
* @nicht-modelliert 10008147/p669/abs2: Außerkrafttreten anderer Paragrafen.
* @nicht-modelliert 10008147/p669/abs3: Nachträgliche Selbstversicherung nach § 18a.
* @nicht-modelliert 10008147/p669/abs4: Evaluierung und Kosten der Träger.
* @nicht-modelliert 10008147/p669/abs6: Befristete Pensionen am 31. Dezember 2013.
* @nicht-modelliert 10008147/p669/abs8: Anwendung des § 25 Abs 3 APG.
* @nicht-modelliert 10008147/p255b/t1/satz3: Verweis auf § 223 Abs 2 (Stichtag); der Stichtag ist Eingabe.
* @nicht-modelliert 10008147/p143a/abs1/satz3: Zuständigkeit des Pensionsversicherungsträgers für den Bescheid; Voraussetzung im Modell als Eingabe.
* @nicht-modelliert 10008147/p143a/abs2/satz2: Ausklammern der Zeiten von Wiedereingliederungsgeld bei der Berechnung der Bemessung; Bemessung nicht gerechnet.
* @nicht-modelliert 10008147/p143b/t1/satz1: Programm des Case Managements ohne Voraussetzung oder Rechtsfolge für den Anspruch.
* @nicht-modelliert 10008147/p143b/t1/satz2: Programm des Case Managements.
* @nicht-modelliert 10008147/p143b/t1/satz3: Bedachtnahme auf Begutachtungen; Programm.
* @nicht-modelliert 10008147/p143b/t1/satz4: Abstimmung zwischen Stellen.
* @nicht-modelliert 10008147/p143b/t1/satz5: Verlangen einer Begutachtung durch den Pensionsversicherungsträger; Verfahrensrecht der Träger.
* @nicht-modelliert 10008147/p143c/abs1: Kostenersatz zwischen den Trägern; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p143c/abs2/satz1: Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p143c/abs2/satz2: Aufteilung durch den Dachverband.
* @nicht-modelliert 10008147/p143c/abs2/satz3: Kostenstelle.
* @nicht-modelliert 10008147/p143c/abs2/satz4: Fälligkeit zwischen Trägern.
* @nicht-modelliert 10008147/p143c/abs3: Geldfluss an Krankenfürsorgeeinrichtungen.
* @nicht-modelliert 10008147/p143c/abs4: Pauschaler Krankenversicherungsbeitrag der Pensionsversicherung; Geldfluss zwischen Trägern.
-/

-- Modultabelle: §§ 143a bis 143c ASVG (Anspruch, Höhe, Ruhen, Teilrehabilitationsgeld), OGH RS0130706, RS0131769, RS0133427, EuGH C-135/19 | `asvg_rehageld_jahrgang`, `asvg_mindestbetrag_nur_inland`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Rehabilitationsgeld143a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 669 Abs 5: Gilt das neue Recht (mit Rehabilitationsgeld)? Geboren vor dem 1. Jänner 1964: nein; am 1. Jänner 1964: offen.
    @key 10008147/p669/abs5 -/
def neuesRecht (geburtstag : Datum) : Wertung :=
  if geburtstag.lt ⟨1964, 1, 1⟩ then nein else if geburtstag = ⟨1964, 1, 1⟩ then offen else ja

theorem asvg_rehageld_jahrgang :
    neuesRecht ⟨1963, 12, 31⟩ = nein ∧ neuesRecht ⟨1964, 1, 1⟩ = offen ∧ neuesRecht ⟨1964, 1, 2⟩ = ja := by decide

/-- § 143a Abs 1 Satz 1: Anspruch ab dem Stichtag, solange die vorübergehende Invalidität dauert, wenn auf Antrag bescheidmäßig
    festgestellt ist, dass die Voraussetzungen des § 255b erfüllt sind. `feststellung`: Liegt der Bescheid vor?
    @key 10008147/p143a/abs1/satz1
    @key 10008147/p255b/t1/satz1
    @key 10008147/p255b/t1/satz2 -/
def anspruch (geburtstag stichtag tag : Datum) (feststellung : Bool) (invaliditaetDauert : Wertung) : Wertung :=
  if tag.lt ⟨2014, 1, 1⟩ then nein
  else if tag.lt ⟨2015, 1, 1⟩ then offen
  else if !feststellung || tag.lt stichtag then nein
  else und (neuesRecht geburtstag) invaliditaetDauert

theorem asvg_rehageld_ab_stichtag :
    anspruch ⟨1980, 5, 5⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ true ja = nein ∧
    anspruch ⟨1980, 5, 5⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ true ja = ja ∧
    anspruch ⟨1980, 5, 5⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ false ja = nein ∧
    anspruch ⟨1980, 5, 5⟩ ⟨2014, 6, 1⟩ ⟨2014, 7, 1⟩ true ja = offen ∧
    anspruch ⟨1980, 5, 5⟩ ⟨2012, 6, 1⟩ ⟨2012, 7, 1⟩ true ja = nein ∧
    anspruch ⟨1960, 5, 5⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true ja = nein := by decide

/-- § 143a Abs 1 Satz 2: Der späteste Tag der jährlichen Überprüfung: ein Jahr nach Zuerkennung oder letzter Begutachtung.
    @key 10008147/p143a/abs1/satz2 -/
def ueberpruefungSpaetestens (letzte : Datum) : Datum := letzte.plusJahre 1

theorem asvg_ueberpruefung_ein_jahr : ueberpruefungSpaetestens ⟨2026, 4, 15⟩ = ⟨2027, 4, 15⟩ := by decide

/-- § 143a Abs 2 Satz 1: Höhe wie das Krankengeld: 50 vH, ab dem 43. Tag 60 vH der Bemessungsgrundlage (Cent je Kalendertag), wie
    `Krankengeld.tagessatz`. `tag`: Tag ab 1 einschließlich der anzurechnenden Krankengeldtage.
    @key 10008147/p143a/abs2/satz1 -/
def grundbetrag (bemessungsgrundlage krankengeldTageVorher tag : Nat) : Nat :=
  Krankengeld.tagessatz bemessungsgrundlage (krankengeldTageVorher + tag)

theorem asvg_krankengeldtage_zaehlen :
    grundbetrag 10000 0 1 = 5000 ∧ grundbetrag 10000 42 1 = 6000 ∧ grundbetrag 10000 0 43 = 6000 := by decide

/-- Richtsatz nach § 293 Abs 1 lit a sublit bb (Cent im Monat), mit Jahr. -/
def richtsatz : Nat → Option Nat
  | 2025 => some EO.Existenzminimum.richtsatz2025
  | 2026 => some EO.Existenzminimum.richtsatz2026
  | 2027 => some EO.Existenzminimum.richtsatz2027
  | _ => none

/-- § 143a Abs 2 Satz 3 und 4: Das Rehabilitationsgeld des Monats ist wenigstens der Richtsatz, aber nur bei rechtmäßigem,
    gewöhnlichem Aufenthalt im Inland. Beträge in Cent je Monat.
    @key 10008147/p143a/abs2/satz3
    @key 10008147/p143a/abs2/satz4 -/
def monatsbetrag (jahr errechnet : Nat) (aufenthaltImInland : Bool) : Option Nat :=
  if aufenthaltImInland then (richtsatz jahr).map (fun r => max errechnet r) else some errechnet

theorem asvg_mindestbetrag_nur_inland :
    monatsbetrag 2026 80000 true = some 130839 ∧ monatsbetrag 2026 80000 false = some 80000 ∧
    monatsbetrag 2026 200000 true = some 200000 ∧ monatsbetrag 2024 80000 true = none := by decide

/-- Wie das Rehabilitationsgeld mit anderen Ansprüchen aus einer für die Bemessung maßgeblichen Erwerbstätigkeit zusammentrifft. -/
inductive Zusammentreffen where
  | entgeltfortzahlung
  | krankengeld
  deriving DecidableEq, Repr

/-- Was dabei ruht. -/
inductive Folge where
  /-- § 143 Abs 1 Z 3 sinngemäß: das Rehabilitationsgeld ruht nach der Höhe der Fortzahlung. -/
  | rehageldRuht (umfang : Krankengeld.Ruhen)
  /-- Das Krankengeld ruht; die Zeit zählt nicht zur Höchstdauer. -/
  | krankengeldRuht
  deriving DecidableEq, Repr

/-- § 143a Abs 3 Satz 1 und 2: Bei Entgeltfortzahlung gilt § 143 Abs 1 Z 3 sinngemäß; bei Krankengeld ruht das Krankengeld.
    Abs 4 Satz 2: Stammen Ansprüche aus einer Erwerbstätigkeit neben dem Teilrehabilitationsgeld, gelten diese Sätze nicht (`none`).
    @key 10008147/p143a/abs3/satz1
    @key 10008147/p143a/abs3/satz2
    @key 10008147/p143a/abs4/satz2 -/
def zusammen (art : Zusammentreffen) (ausTeilrehageldErwerb : Bool) (fortzahlungProzent : Nat) : Option Folge :=
  if ausTeilrehageldErwerb then none
  else match art with
    | .entgeltfortzahlung => some (.rehageldRuht (Krankengeld.ruhen fortzahlungProzent))
    | .krankengeld => some .krankengeldRuht

theorem asvg_zusammentreffen_folgen :
    zusammen .entgeltfortzahlung false 100 = some (.rehageldRuht .ganz) ∧
    zusammen .entgeltfortzahlung false 50 = some (.rehageldRuht .zurHaelfte) ∧
    zusammen .krankengeld false 0 = some .krankengeldRuht ∧ zusammen .krankengeld true 0 = none := by decide

/-- § 143a Abs 3 Satz 3: Zeiten, in denen das Krankengeld wegen des Rehabilitationsgeldbezugs ruht, zählen nicht zur Höchstdauer.
    @key 10008147/p143a/abs3/satz3 -/
def zaehltZurHoechstdauer (krankengeldTage davonRuhtWegenRehageld : Nat) : Nat := krankengeldTage - davonRuhtWegenRehageld

theorem asvg_rehageld_zeit_nicht_angerechnet : zaehltZurHoechstdauer 100 30 = 70 ∧ zaehltZurHoechstdauer 100 0 = 100 := by decide

/-- § 143a Abs 4 Satz 1: Teilrehabilitationsgeld, wenn zugleich ein Erwerbseinkommen über der Geringfügigkeitsgrenze (§ 5 Abs 2,
    hier als Cent je Monat) gebührt, sonst das volle.
    @key 10008147/p143a/abs4/satz1 -/
def istTeilleistung (erwerbseinkommenMonat grenzeMonat : Nat) : Bool := decide (grenzeMonat < erwerbseinkommenMonat)

theorem asvg_teilrehageld_ueber_grenze : istTeilleistung 55110 55110 = false ∧ istTeilleistung 55111 55110 = true := by decide

/-- § 143a Abs 5: Wer wiederholt Mitwirkungspflichten verletzt und so den Ablauf vereitelt oder verzögert, kann mit Ruhen belegt
    werden, aber nur nach schriftlichem Hinweis auf die Folgen. Höchstens `offen`.
    @key 10008147/p143a/abs5 -/
def ruhenVerfuegbar (wiederholtNichtMitgewirkt schriftlichHingewiesen : Bool) : Wertung :=
  if wiederholtNichtMitgewirkt && schriftlichHingewiesen then offen else nein

theorem asvg_rehageld_ruhen_nur_mit_hinweis (w : Bool) : ruhenVerfuegbar w false = nein ∧ ruhenVerfuegbar true true = offen := by
  cases w <;> decide

/-- Die Grenzen der Zeit (2014 offen, ab 2015 ab Stichtag) und die Richtsätze 2025 bis 2027. -/
theorem asvg_rehageld_zeitgrenzen :
    anspruch ⟨1970, 1, 1⟩ ⟨2013, 1, 1⟩ ⟨2013, 12, 31⟩ true ja = nein ∧ anspruch ⟨1970, 1, 1⟩ ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ true ja = offen ∧
    anspruch ⟨1970, 1, 1⟩ ⟨2014, 1, 1⟩ ⟨2014, 12, 31⟩ true ja = offen ∧ anspruch ⟨1970, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ true ja = ja ∧
    richtsatz 2025 = some 127399 ∧ richtsatz 2026 = some 130839 ∧ richtsatz 2027 = some 135157 ∧ richtsatz 2024 = none := by
  decide +kernel

end AustrianLawLean.ASVG.Rehabilitationsgeld143a
