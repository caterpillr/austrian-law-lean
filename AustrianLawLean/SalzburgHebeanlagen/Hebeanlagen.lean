import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SbgHebV.Pruefintervalle
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Hebeanlagengesetz: Anwendungsbereich, Aufzug, Inbetriebnahme, Sperre, Strafe

Keine Rechtsauskunft. Siehe README.

Gesetz: Salzburger Hebeanlagengesetz (Gesetzesnummer 20001002, RIS, Landesrecht Salzburg), Fassung in Kraft am 1. Jänner 2027.
Fassung: § 1 (`LSB40018212`), § 2 (`LSB40018213`), § 5 (`LSB40018216`), § 8 (`LSB40018219`), § 13 (`LSB40018224`).
Die Fassung gilt laut RIS-Index seit 1. Juli 2016; eine ältere Fassung gibt es nicht. Das Gesetz ist mit dem Salzburger Bautechnikgesetz 2015 in Kraft
getreten (§ 15 Abs 1).

Zitate (wörtlich, gekürzt):
* **§ 1 Abs 1:** „Dieses Gesetz regelt die technischen Erfordernisse und den Betrieb von Hebeanlagen.“
* **§ 2 Z 1:** „um mehr als 15° geneigten Führungen“.
* **§ 2 Z 3:** „dessen Fahrgeschwindigkeit aber 0,15 m/s nicht überschreitet“.
* **§ 5 Abs 3:** „Eine Inbetriebnahme der Hebeanlage vor Ausstellung des Prüfzeugnisses und Aufnahme einer Abschrift davon in das
  Hebeanlagenbuch ist unzulässig.“
* **§ 8 Abs 3 Satz 2:** „Sie hat die Sperre der Hebeanlage mit Bescheid anzuordnen, wenn“.
* **§ 13 Abs 2:** „mit Geldstrafe bis zu 25.000 €“.

Annahmen (Lesarten, im Modell ausdrücklich):
* **§ 1 Abs 1 Z 1 bis 11 (Ausnahmen):** Ob eine Anlage eine dieser Ausnahmen erfüllt, ist eine Tatsache und kommt als Liste der zutreffenden
  Ausnahmen herein. Ohne Eintrag gilt das Gesetz.
* **§ 2 Z 1 (Aufzug):** Die Neigung wird in Zehntel-Grad angegeben (150 = 15,0°); „mehr als 15°“ heißt strikt größer. Ein reiner
  Güteraufzug ist nach lit c nur erfasst, wenn der Lastträger betretbar ist und über Innensteuerung verfügt. Sonst ist das Ergebnis
  `offen`: § 2 Z 4 nennt ihn trotzdem „ein Aufzug gemäß Z 1“, Z 1 lit c schließt ihn nach dem Wortlaut aus.
* **§ 2 Z 3 (Geschwindigkeit):** Die Fahrgeschwindigkeit wird in mm/s eingegeben (0,15 m/s = 150 mm/s); „nicht überschreitet“ heißt höchstens 150.
* **§ 7 Abs 1 (Prüfintervalle):** stehen in der Salzburger Hebeanlagenverordnung und sind in `SbgHebV.Pruefintervalle` gerechnet;
  ob „nicht gemäß § 7 Abs 1 überprüft“ zutrifft, folgt daraus (`ueberpruefungVersaeumt`).
* **Strafbarkeit:** Neben dem Tatbestand braucht es Strafmündigkeit (§ 4 Abs 1 VStG: erst ab dem Tag nach dem 14. Geburtstag) und
  ein Verschulden (§ 5 VStG, Eingabe). Rechtfertigung, Zurechnungsfähigkeit und Verjährung sind nicht geprüft.
* **§ 5 Abs 3 (Inbetriebnahme):** Unzulässig ist die Inbetriebnahme „vor Ausstellung des Prüfzeugnisses und Aufnahme einer
  Abschrift“. Die Abschrift kann erst nach der Ausstellung aufgenommen werden; vor ihrer Aufnahme liegt die Inbetriebnahme daher auch dann,
  wenn das Zeugnis schon ausgestellt ist. Das Verbot fällt erst weg, wenn beides geschehen ist.
* **§ 8 Abs 3 (Sperre):** Die Gründe des Aufzählungssatzes sind eigenständig (`sperreAnzuordnen`); Z 4 hat zwei Fälle (Prüfung nicht
  durchgeführt, erforderliche Maßnahmen nicht gesetzt). Der Satz davor (Mängelbehebung nicht oder nicht fristgerecht) ist ein eigener Satz
  und keine Vorbedingung. Die Sperre bei „Gefahr in Verzug“ (Schlussteil) ist nicht modelliert.
* **§ 13 Abs 2 (Strafrahmen):** „bis zu 25.000 €“ ist eine Obergrenze in Cent (2 500 000). Die Ersatzfreiheitsstrafe („bis sechs Wochen“) ist
  nicht berechnet; das Modell prüft nur den Geldbetrag.

## Nicht modelliert

* § 3 (technische Erfordernisse, Verordnung der Landesregierung): Verordnung, Stand der Technik, Barrierefreiheit ohne Rechnung.
* § 4 Abs 1 und § 5 Abs 1 bis 2 (Vorprüfung und Abnahme durch die Inspektionsstelle): Verfahrensregeln; nur § 5 Abs 3 ist als Verbot modelliert.
* § 6 Abs 2 (Beauftragung der Inspektionsstelle), § 7 Abs 2 (außerordentliche Überprüfung): kein Rechenwert hier; die Intervalle des
  § 7 Abs 1 stehen in der Salzburger Hebeanlagenverordnung (`SbgHebV.Pruefintervalle`).
* § 9 (Hebeanlagenbuch): Eintragungen, keine Frist.
* § 10 und § 11 (sicherheitstechnische Prüfung, Modernisierung): Verordnungsermächtigung; der Verweis in § 8 Abs 3 Z 4 ist als Eingabe behandelt.
* § 13 Abs 1 Z 2 bis 5 (Mängelbehebung und Unfallmeldung, Außerbetriebsetzung, Inspektionsstelle): Tatbestände als Verhaltensnormen,
  ohne Wertung im Modell.
* § 15 Abs 3 (Aufzugsprüfer gelten als Hebeanlagenprüfer): Übergangsregel, nicht als Rechtsfolge modelliert.
* Zuständigkeit (§ 12 eigener Wirkungsbereich der Gemeinde): keine Rechnung.
* § 2 Z 2 (Hebeanlage als Oberbegriff) und Z 4 bis 12 (Güteraufzug, Kleingüteraufzug, Treppenschrägaufzug, Fahrtreppe, Fahrsteig,
  Hubtisch): nicht modelliert; Z 6 bis 9 gehören nicht zum Aufzug nach Z 1.

## Rechtsprechung

Keine Treffer in den RIS-Suchen vom 1. Jänner 2027 (Lvwg, Vwgh; Stichworte Hebeanlage, Hebeanlagengesetz). Es ist kein Rechtssatz zugeschrieben.

## Geltungsbeginn

Alle Regeln gelten für die Fassung seit 1. Juli 2016. Die Verordnungen nach § 3 Abs 2, § 10 und § 11 sind hier nicht gelesen.

## Stellen

@nicht-modelliert 20001002/p1/abs1/satz1: Gegenstand des Gesetzes
@nicht-modelliert 20001002/p1/abs2: Zuständigkeiten des Bundes und sonstige Vorschriften bleiben unberührt
@nicht-modelliert 20001002/p2/t1/satz1: Einleitung der Begriffsbestimmungen
@nicht-modelliert 20001002/p2/z2: Oberbegriff Hebeanlage
@nicht-modelliert 20001002/p2/z4: Güteraufzug; sein Widerspruch zu Z 1 lit c ist der Grund für das `offen` in `istAufzug`
@nicht-modelliert 20001002/p2/z5: Kleingüteraufzug; seine Prüffrist steht in `SbgHebV.Pruefintervalle` (Eingabe `kleingueter`)
@nicht-modelliert 20001002/p2/z6: Treppenschrägaufzug, Begriff ohne eigene Rechtsfolge hier
@nicht-modelliert 20001002/p2/z7: Fahrtreppe, Begriff
@nicht-modelliert 20001002/p2/z8: Fahrsteig, Begriff
@nicht-modelliert 20001002/p2/z9: Hubtisch, Begriff
@nicht-modelliert 20001002/p2/z10: Lastträger, Begriff
@nicht-modelliert 20001002/p2/z11: Betreiber, als Eingabe `betreiber`
@nicht-modelliert 20001002/p2/z12: Inspektionsstelle, Begriff
@nicht-modelliert 20001002/p5/abs1/satz1: Pflicht zum Prüfzeugnis vor der Inbetriebnahme, mit Abs 3 gerechnet
@nicht-modelliert 20001002/p5/abs1/z1: Inhalt des Zeugnisses (technische Erfordernisse)
@nicht-modelliert 20001002/p5/abs1/z2: Inhalt des Zeugnisses (Mängelfreiheit)
@nicht-modelliert 20001002/p5/abs2: Aushändigung und Eintragung durch die Inspektionsstelle
@nicht-modelliert 20001002/p8/abs1/satz1: Behebung wahrgenommener Mängel, Maßnahmen ohne Frist
@nicht-modelliert 20001002/p8/abs1/satz3: Vermerk im Hebeanlagenbuch durch das ausführende Unternehmen
@nicht-modelliert 20001002/p8/abs2: Außerbetriebnahme bei fehlender Betriebssicherheit; Folge in § 8 Abs 3 Z 3 (Sperre)
@nicht-modelliert 20001002/p8/abs3/satz1: Behördlicher Auftrag bei versäumter Mängelbehebung
@nicht-modelliert 20001002/p8/abs3/s1: Sperre durch unmittelbaren Zwang bei Gefahr in Verzug
@nicht-modelliert 20001002/p13/abs1/z2: Nichterfüllung der Pflichten nach § 8 Abs 1 oder eines Auftrags nach Abs 3; Tatbestand ohne eigene Funktion
@nicht-modelliert 20001002/p13/abs1/z3: Nichtaußerbetriebsetzung, Tatbestand ohne eigene Funktion
@nicht-modelliert 20001002/p13/abs1/z4: Wiederinbetriebnahme trotz Sperre, Tatbestand ohne eigene Funktion
@nicht-modelliert 20001002/p13/abs1/z5: Pflichtverletzung der Inspektionsstelle

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SalzburgHebeanlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Geltung nach dem Stichtag: die Fassung gilt seit 1. Juli 2016 (RIS-Index). Ein früherer Stichtag ist nicht gelesen: `offen`, nicht `nein`. -/
def geltungFuer (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2016, 7, 1⟩ then .offen else .ja

example : geltungFuer ⟨2015, 12, 31⟩ = .offen := by decide
example : geltungFuer ⟨2016, 7, 1⟩ = .ja := by decide

/-- Die Ausnahmen des § 1 Abs 1 Z 1 bis 11, eine Tatsache je Anlage.
    @key 20001002/p1/abs1/satz2
    @key 20001002/p1/abs1/z1
    @key 20001002/p1/abs1/z2
    @key 20001002/p1/abs1/z3
    @key 20001002/p1/abs1/z4
    @key 20001002/p1/abs1/z5
    @key 20001002/p1/abs1/z6
    @key 20001002/p1/abs1/z7
    @key 20001002/p1/abs1/z8
    @key 20001002/p1/abs1/z9
    @key 20001002/p1/abs1/z10
    @key 20001002/p1/abs1/z11 -/
inductive Ausnahme where
  /-- Z 1: Eisenbahn-, Luftfahrt-, Schifffahrts-, Bergwerks-, militärische Anlagen und gewerbliche Betriebsanlagen. -/
  | betriebsanlage
  /-- Z 2: Baustellenaufzüge. -/
  | baustellenaufzug
  /-- Z 3: Heu- und Tennenkräne. -/
  | heuTennenkran
  /-- Z 4: seilgeführte Einrichtungen einschließlich Seilbahnen. -/
  | seilgefuehrt
  /-- Z 5: Hebeanlagen, von denen aus Arbeiten durchgeführt werden. -/
  | arbeitsbuehne
  /-- Z 6: Schachtförderanlagen. -/
  | schachtfoerderung
  /-- Z 7: Beförderung von Darstellern bei Veranstaltungen einschließlich Proben. -/
  | darsteller
  /-- Z 8: in Beförderungsmittel eingebaute Hebeanlagen. -/
  | beförderungsmittel
  /-- Z 9: Hebeanlagen, die mit einer Maschine verbunden sind und ausschließlich für den Zugang zu Arbeitsplätzen einschließlich
      Wartungs- und Inspektionspunkten an Maschinen bestimmt sind. -/
  | maschinenzugang
  /-- Z 10: Zahnradbahnen. -/
  | zahnradbahn
  /-- Z 11: Hubtische zur ausschließlichen Beförderung von Gütern. -/
  | hubtischGueter

/-- § 1 Abs 1: Das Gesetz gilt, wenn keine Ausnahme zutrifft. Ob die Anlage eine Hebeanlage nach § 2 Z 2 ist, prüft diese Funktion nicht;
    `gilt []` sagt nur, dass keine Ausnahme vorliegt. -/
def gilt (ausnahmen : List Ausnahme) : Bool :=
  ausnahmen.isEmpty

/-- § 2 Z 1 lit a bis c: Wofür der Aufzug bestimmt ist. -/
inductive Befoerderung where
  /-- lit a: nur zur Personenbeförderung. -/
  | personen
  /-- lit b: zur Personen- und Güterbeförderung. -/
  | personenUndGueter
  /-- lit c: nur Güter, Lastträger betretbar und mit Steuerung im Inneren oder in Reichweite. -/
  | gueterBetretbar
  /-- Nur Güter, ohne betretbaren Lastträger oder ohne Innensteuerung. -/
  | gueterSonst

/-- § 2 Z 1: Ein Aufzug ist ein Hebezeug, das zwischen festgelegten Ebenen an starren, um mehr als 15° geneigten Führungen verkehrt
    und für eine der Beförderungen der lit a bis c bestimmt ist. `neigungZehntelGrad` ist die Neigung in Zehntel-Grad (150 = 15,0°).
    Ein reiner Güteraufzug außerhalb der lit c ist `offen` (§ 2 Z 4 und Z 1 lit c widersprechen einander).
    @key 20001002/p2/z1/satz1
    @key 20001002/p2/z1/lita
    @key 20001002/p2/z1/litb
    @key 20001002/p2/z1/litc -/
def istAufzug (starreFuehrung zwischenEbenen : Bool) (neigungZehntelGrad : Nat) (art : Befoerderung) : Wertung :=
  if starreFuehrung && zwischenEbenen && decide (150 < neigungZehntelGrad) then
    match art with
    | .gueterSonst => .offen
    | _ => .ja
  else .nein

/-- § 2 Z 3: Eine Hebeeinrichtung für Personen ist ein Hebezeug, auf das die Voraussetzungen der Z 1 zutreffen und dessen
    Fahrgeschwindigkeit 0,15 m/s (150 mm/s) nicht überschreitet. `personenbefoerderung`: das Hebezeug ist für Personen bestimmt.
    @key 20001002/p2/z3 -/
def istHebeeinrichtung (aufzug : Wertung) (personenbefoerderung : Bool) (geschwindigkeitMmS : Nat) : Wertung :=
  Wertung.und aufzug (Wertung.ofBool (personenbefoerderung && decide (geschwindigkeitMmS ≤ 150)))

/-- Ein Aufzug mit 15,1° Neigung ist erfasst, einer mit 15,0° nicht; ein nicht betretbarer Güteraufzug bleibt offen. -/
example : istAufzug true true 151 .personen = .ja := by decide
example : istAufzug true true 150 .personen = .nein := by decide
example : istAufzug true true 900 .gueterBetretbar = .ja ∧ istAufzug true true 900 .personenUndGueter = .ja ∧
    istAufzug true true 900 .gueterSonst = .offen ∧ istAufzug false true 900 .personen = .nein ∧
    istAufzug true false 900 .gueterSonst = .nein := by decide

/-- Eine Anlage für Personen mit 0,15 m/s ist eine Hebeeinrichtung, eine mit 0,16 m/s nicht; ein reiner Güteraufzug nie. -/
example : istHebeeinrichtung .ja true 150 = .ja := by decide
example : istHebeeinrichtung .ja true 151 = .nein := by decide
example : istHebeeinrichtung .ja false 100 = .nein := by decide

/-- Die Geschwindigkeitsgrenze ist monoton: was bei einer höheren Geschwindigkeit erfasst ist, ist es auch bei einer niedrigeren. -/
theorem hebeeinrichtung_geschwindigkeit_mono (a : Wertung) (p : Bool) (g g' : Nat) (hg : g ≤ g')
    (h : istHebeeinrichtung a p g' = .ja) : istHebeeinrichtung a p g = .ja := by
  have k : ∀ (a : Wertung) (x y : Bool), (x = true → y = true) →
      Wertung.und a (Wertung.ofBool x) = .ja → Wertung.und a (Wertung.ofBool y) = .ja := by
    intro a x y; cases a <;> cases x <;> cases y <;> simp [Wertung.und, Wertung.ofBool]
  unfold istHebeeinrichtung at *
  refine k a _ _ ?_ h
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  rintro ⟨h1, h2⟩
  exact ⟨h1, by omega⟩

/-- Die Voraussetzungen des Satzes sind erfüllbar. -/
example : istHebeeinrichtung .ja true 100 = .ja :=
  hebeeinrichtung_geschwindigkeit_mono .ja true 100 150 (by decide) (by decide)

/-- § 7 Abs 1, § 8 Abs 3 Z 2: Ist die regelmäßige Überprüfung versäumt? Die Frist steht in der Salzburger Hebeanlagenverordnung
    (`SbgHebV.Pruefintervalle`). `ueberprueft`: die Überprüfung ist erfolgt. `nein`, wenn erfolgt; sonst das Gegenteil der
    Rechtzeitigkeit am Tag `tag` zum Stichtag `stichtag`. -/
def ueberpruefungVersaeumt (anlage : SbgHebV.Pruefintervalle.Anlage) (stichtag tag : Datum) (ueberprueft : Bool) : Wertung :=
  if ueberprueft then .nein else Wertung.nicht (SbgHebV.Pruefintervalle.rechtzeitig anlage stichtag tag)

example : ueberpruefungVersaeumt .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ false = .nein ∧
    ueberpruefungVersaeumt .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ false = .ja ∧
    ueberpruefungVersaeumt .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ true = .nein ∧
    ueberpruefungVersaeumt .hubtischNurGueter ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ false = .offen := by decide +kernel

/-- § 8 Abs 1 Satz 2: Unfälle und außergewöhnliche Vorfälle sind unverzüglich der Behörde und der Inspektionsstelle zu melden. Die
    Pflicht ist erfüllt, wenn beide informiert sind und unverzüglich (Wertung).
    @key 20001002/p8/abs1/satz2 -/
def unfallGemeldet (anBehoerde anInspektionsstelle : Bool) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool anBehoerde) (Wertung.und (Wertung.ofBool anInspektionsstelle) unverzueglich)

example : unfallGemeldet true true .ja = .ja ∧ unfallGemeldet false true .ja = .nein ∧ unfallGemeldet true false .ja = .nein ∧
    unfallGemeldet true true .nein = .nein ∧ unfallGemeldet true true .offen = .offen := by decide

/-- § 5 Abs 3: Die Inbetriebnahme vor Ausstellung des Prüfzeugnisses und Aufnahme der Abschrift ist unzulässig. `zeugnis` und
    `abschrift` sagen, ob das jeweilige Ereignis vor der Inbetriebnahme eingetreten ist. `false` heißt nur, dass diese Bestimmung nicht
    entgegensteht.
    @key 20001002/p5/abs3 -/
def inbetriebnahmeVerboten (zeugnis abschrift : Bool) : Bool :=
  !(zeugnis && abschrift)

example : inbetriebnahmeVerboten true true = false := rfl
example : inbetriebnahmeVerboten false false = true := rfl
/-- Zeugnis ausgestellt, Abschrift noch nicht im Hebeanlagenbuch: verboten. -/
example : inbetriebnahmeVerboten true false = true := rfl

/-- § 8 Abs 3 Satz 2: Die Behörde ordnet die Sperre mit Bescheid an, wenn (1) die Anlage vor der Abnahmeprüfung betrieben wird, (2) sie
    nicht nach § 7 Abs 1 überprüft worden ist (`nichtUeberprueft`, aus `ueberpruefungVersaeumt`), (3) die Betriebssicherheit nicht
    gegeben ist oder (4) im Fall des § 10 die sicherheitstechnische Prüfung nicht oder nicht fristgerecht durchgeführt wird oder die
    erforderlichen Maßnahmen nicht oder nicht fristgerecht gesetzt werden. Jeder Grund genügt.
    @key 20001002/p8/abs3/satz2
    @key 20001002/p8/abs3/z1
    @key 20001002/p8/abs3/z2
    @key 20001002/p8/abs3/z3
    @key 20001002/p8/abs3/z4 -/
def sperreAnzuordnen (vorAbnahme : Bool) (nichtUeberprueft : Wertung) (nichtBetriebssicher sicherheitspruefungFehlt massnahmenFehlen : Bool) :
    Wertung :=
  Wertung.oder (Wertung.ofBool (vorAbnahme || nichtBetriebssicher || sicherheitspruefungFehlt || massnahmenFehlen)) nichtUeberprueft

/-- Ein Betrieb vor der Abnahmeprüfung führt zur Sperre. -/
example : sperreAnzuordnen true .nein false false false = .ja := rfl

/-- Die Prüfung nach § 10 ist gemacht, die Maßnahmen fehlen: Sperre (Z 4, zweiter Fall). -/
example : sperreAnzuordnen false .nein false false true = .ja := rfl

/-- Ohne einen der Gründe gibt es keine Sperre nach § 8 Abs 3 Satz 2; ist die Überprüfung offen, bleibt es offen. -/
example : sperreAnzuordnen false .nein false false false = .nein ∧ sperreAnzuordnen false .offen false false false = .offen ∧
    sperreAnzuordnen false .ja false false false = .ja ∧ sperreAnzuordnen false .nein true false false = .ja ∧
    sperreAnzuordnen false .nein false true false = .ja := by decide

/-- § 13 Abs 1 Z 1: Wer als Betreiber eine neu errichtete oder wesentlich geänderte Anlage ohne Prüfzeugnis in Betrieb nimmt oder
    nehmen lässt, begeht eine Verwaltungsübertretung. Dazu kommen Strafmündigkeit (ab dem Tag nach dem 14. Geburtstag, § 4 Abs 1
    VStG) und ein Verschulden (`verschulden`, § 5 VStG). Vor dem 1. Juli 2016 `offen`.
    @key 20001002/p13/abs1/satz1
    @key 20001002/p13/abs1/z1 -/
def ohnePruefzeugnisStrafbar (betreiber neuOderWesentlichGeaendert zeugnisFehlt inBetriebGenommen : Bool)
    (geboren tattag : Datum) (verschulden : Wertung) : Wertung :=
  if geltungFuer tattag = .offen then .offen
  else if !Datum.vollendetNachAblauf geboren tattag 14 then .nein
  else Wertung.und (Wertung.ofBool (betreiber && neuOderWesentlichGeaendert && zeugnisFehlt && inBetriebGenommen)) verschulden

/-- Der Betreiber nimmt eine neu errichtete Anlage ohne Prüfzeugnis in Betrieb: strafbar; ohne Neuerrichtung oder für eine andere Person
    nicht nach § 13 Abs 1 Z 1. Unter 14 Jahren und ohne Verschulden nicht. -/
example : ohnePruefzeugnisStrafbar true true true true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .ja = .ja ∧
    ohnePruefzeugnisStrafbar true false true true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .ja = .nein ∧
    ohnePruefzeugnisStrafbar false true true true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .ja = .nein ∧
    ohnePruefzeugnisStrafbar true true false true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .ja = .nein ∧
    ohnePruefzeugnisStrafbar true true true false ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .ja = .nein ∧
    ohnePruefzeugnisStrafbar true true true true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .nein = .nein ∧
    ohnePruefzeugnisStrafbar true true true true ⟨1980, 1, 1⟩ ⟨2027, 1, 15⟩ .offen = .offen ∧
    ohnePruefzeugnisStrafbar true true true true ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ .ja = .nein ∧
    ohnePruefzeugnisStrafbar true true true true ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ .ja = .ja ∧
    ohnePruefzeugnisStrafbar true true true true ⟨1980, 1, 1⟩ ⟨2015, 12, 31⟩ .ja = .offen := by decide

/-- § 13 Abs 2: Geldstrafe bis zu 25.000 €, in Cent.
    @key 20001002/p13/abs2 -/
def strafObergrenzeCent : Nat := 2500000

def strafeZulaessig (betragCent : Nat) : Bool :=
  decide (betragCent ≤ strafObergrenzeCent)

example : strafeZulaessig 2500000 = true := by decide
example : strafeZulaessig 2500001 = false := by decide

/-- Eine geringere Strafe bleibt innerhalb der Obergrenze. -/
theorem strafe_unter_obergrenze (b b' : Nat) (h : strafeZulaessig b = true) (hb : b' ≤ b) :
    strafeZulaessig b' = true := by
  unfold strafeZulaessig at *
  simp only [decide_eq_true_eq] at *
  omega

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: vertauschte Argumente von `Wertung.und`.
-/

/-- Beginn der Fassung. -/
example : geltungFuer ⟨2016, 6, 30⟩ = .offen ∧
    geltungFuer ⟨2016, 7, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.SalzburgHebeanlagen
