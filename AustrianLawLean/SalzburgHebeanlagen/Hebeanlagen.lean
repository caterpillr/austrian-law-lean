import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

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
* **§ 2 Z 1 (Aufzug):** Die Neigung wird in Zehntel-Grad angegeben (150 = 15,0°); „mehr als 15°“ heißt strikt größer. Ob die Beförderung
  nur Personen, Personen und Güter oder nur Güter betrifft, ist für die Erfassung nicht entscheidend: Güteraufzüge (Z 4, Z 5) sind ebenfalls
  Hebezeuge nach Z 1, auch wenn der Lastträger nicht betretbar ist. Lesart, weil Z 4 und Z 5 den Aufzug nach Z 1 voraussetzen.
* **§ 2 Z 3 (Geschwindigkeit):** Die Fahrgeschwindigkeit wird in mm/s eingegeben (0,15 m/s = 150 mm/s); „nicht überschreitet“ heißt höchstens 150.
* **§ 5 Abs 3 (Inbetriebnahme):** Der Satz nennt beides („Ausstellung des Prüfzeugnisses und Aufnahme einer Abschrift“). Sind beide
  Ereignisse vor der Inbetriebnahme eingetreten, ist sie nicht verboten (`nein`); sind beide nicht eingetreten, ist sie verboten (`ja`);
  bei einem von beiden ist der Wortlaut offen (`offen`). Die Gegenlesart (schon ein fehlendes Ereignis verbietet) ist als Lesart genannt.
* **§ 8 Abs 3 (Sperre):** Die vier Gründe des Aufzählungssatzes sind eigenständig (`sperreAnzuordnen`). Der Satz davor (Mängelbehebung
  nicht oder nicht fristgerecht) ist nicht als Vorbedingung modelliert. Die Sperre bei „Gefahr in Verzug“ (Schlussteil) ist nicht modelliert.
* **§ 13 Abs 2 (Strafrahmen):** „bis zu 25.000 €“ ist eine Obergrenze in Cent (2 500 000). Die Ersatzfreiheitsstrafe („bis sechs Wochen“) ist
  nicht berechnet; das Modell prüft nur den Geldbetrag.

## Nicht modelliert

* § 3 (technische Erfordernisse, Verordnung der Landesregierung): Verordnung, Stand der Technik, Barrierefreiheit ohne Rechnung.
* § 4 Abs 1 und § 5 Abs 1 bis 2 (Vorprüfung und Abnahme durch die Inspektionsstelle): Verfahrensregeln; nur § 5 Abs 3 ist als Verbot modelliert.
* § 6 Abs 2 (Beauftragung der Inspektionsstelle), § 7 (regelmäßige Überprüfung: Intervalle nach Verordnung), § 7 Abs 2 (außerordentliche Überprüfung): Intervalle
  und Umfang stehen in einer Verordnung, die nicht gelesen ist.
* § 9 (Hebeanlagenbuch): Eintragungen, keine Frist.
* § 10 und § 11 (sicherheitstechnische Prüfung, Modernisierung): Verordnungsermächtigung; der Verweis in § 8 Abs 3 Z 4 ist als Eingabe behandelt.
* § 13 Abs 1 Z 2 bis 5 (Mängelbehebung, Außerbetriebsetzung, Inspektionsstelle): Tatbestände als Verhaltensnormen, ohne Wertung im Modell.
* § 15 Abs 3 (Aufzugsprüfer gelten als Hebeanlagenprüfer): Übergangsregel, nicht als Rechtsfolge modelliert.
* Zuständigkeit (§ 12 eigener Wirkungsbereich der Gemeinde): keine Rechnung.
* § 2 Z 2 (Hebeanlage als Oberbegriff) und Z 4 bis 12 (Güteraufzug, Kleingüteraufzug, Treppenschrägaufzug, Fahrtreppe, Fahrsteig,
  Hubtisch): nicht modelliert; Z 4 und Z 5 sind über Z 1 erfasst (Lesart), Z 6 bis 9 gehören nicht zum Aufzug nach Z 1.
* § 8 Abs 3 Z 4, zweiter Fall („Maßnahmen … nicht oder nicht fristgerecht gesetzt“) im Fall des § 10: nicht modelliert.
* § 2 Z 1 lit a bis c (Beförderung nur Personen, Personen und Güter, nur Güter mit betretbarem Lastträger): nicht unterschieden.

## Rechtsprechung

Keine Treffer in den RIS-Suchen vom 1. Jänner 2027 (Lvwg, Vwgh; Stichworte Hebeanlage, Hebeanlagengesetz). Es ist kein Rechtssatz zugeschrieben.

## Geltungsbeginn

Alle Regeln gelten für die Fassung seit 1. Juli 2016. Verordnungen nach § 3 Abs 2, § 7 Abs 1, § 10 und § 11 sind nicht gelesen.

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

/-- Die Ausnahmen des § 1 Abs 1 Z 1 bis 11, eine Tatsache je Anlage. -/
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

/-- § 2 Z 1: Ein Aufzug ist ein Hebezeug, das zwischen festgelegten Ebenen an starren, um mehr als 15° geneigten Führungen verkehrt.
    `neigungZehntelGrad` ist die Neigung in Zehntel-Grad (150 = 15,0°). Die Beförderungsarten lit a bis c werden nicht unterschieden
    (Lesart, siehe Kopf). -/
def istAufzug (starreFuehrung zwischenEbenen : Bool) (neigungZehntelGrad : Nat) : Bool :=
  starreFuehrung && zwischenEbenen && decide (150 < neigungZehntelGrad)

/-- § 2 Z 3: Eine Hebeeinrichtung für Personen ist ein Aufzug nach Z 1, dessen Fahrgeschwindigkeit 0,15 m/s (150 mm/s) nicht überschreitet. -/
def istHebeeinrichtung (aufzug : Bool) (geschwindigkeitMmS : Nat) : Bool :=
  aufzug && decide (geschwindigkeitMmS ≤ 150)

/-- Ein Aufzug mit 15,1° Neigung ist erfasst, einer mit 15,0° nicht. -/
example : istAufzug true true 151 = true := by decide
example : istAufzug true true 150 = false := by decide

/-- Eine Anlage mit 0,15 m/s ist eine Hebeeinrichtung für Personen, eine mit 0,16 m/s nicht. -/
example : istHebeeinrichtung true 150 = true := by decide
example : istHebeeinrichtung true 151 = false := by decide
example : istHebeeinrichtung true 160 = false := by decide

/-- Wer schneller fährt, fällt aus der Hebeeinrichtung heraus, nicht hinein: die Geschwindigkeitsgrenze ist monoton. -/
theorem hebeeinrichtung_geschwindigkeit_mono (a : Bool) (g g' : Nat) (hg : g ≤ g')
    (h : istHebeeinrichtung a g' = true) : istHebeeinrichtung a g = true := by
  unfold istHebeeinrichtung at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- § 5 Abs 3: Die Inbetriebnahme vor Ausstellung des Prüfzeugnisses und Aufnahme der Abschrift ist unzulässig. `zeugnis` und
    `abschrift` sagen, ob das jeweilige Ereignis vor der Inbetriebnahme eingetreten ist. Sind beide eingetreten, ist sie nicht verboten
    (`nein`); sind beide nicht eingetreten, ist sie verboten (`ja`); bei einem von beiden liegt der Wortlaut nicht fest (`offen`).
    Lesart: ein Verbot nur vor beiden Ereignissen; die Gegenlesart (schon ein fehlendes Ereignis genügt) ergäbe bei einem von beiden `ja`. -/
def inbetriebnahmeVerboten (zeugnis abschrift : Bool) : Wertung :=
  match zeugnis, abschrift with
  | true, true => .nein
  | false, false => .ja
  | _, _ => .offen

example : inbetriebnahmeVerboten true true = .nein := rfl
example : inbetriebnahmeVerboten false false = .ja := rfl
example : inbetriebnahmeVerboten true false = .offen := rfl

/-- § 8 Abs 3 Satz 2: Die Behörde ordnet die Sperre mit Bescheid an, wenn (1) die Anlage vor der Abnahmeprüfung betrieben wird, (2) sie
    nicht nach § 7 Abs 1 überprüft worden ist, (3) die Betriebssicherheit nicht gegeben ist oder (4) im Fall des § 10 die
    sicherheitstechnische Prüfung fehlt. Jeder der vier Gründe genügt (Lesart des Aufzählungssatzes). Die Vorbedingung des Satzes davor
    (Mängelbehebung nicht oder nicht fristgerecht) ist nicht Teil der Funktion; Z 4 betrifft nur die sicherheitstechnische Prüfung. -/
def sperreAnzuordnen (vorAbnahme nichtUeberprueft nichtBetriebssicher sicherheitspruefungFehlt : Bool) : Bool :=
  vorAbnahme || nichtUeberprueft || nichtBetriebssicher || sicherheitspruefungFehlt

/-- Ein Betrieb vor der Abnahmeprüfung führt zur Sperre. -/
example : sperreAnzuordnen true false false false = true := rfl

/-- Ohne einen der vier Gründe gibt es keine Sperre nach § 8 Abs 3. -/
example : sperreAnzuordnen false false false false = false := rfl

/-- § 13 Abs 1 Z 1: Eine neu errichtete oder wesentlich geänderte Anlage ohne Prüfzeugnis in Betrieb zu nehmen ist eine Verwaltungsübertretung. -/
def ohnePruefzeugnisStrafbar (neuOderWesentlichGeaendert zeugnisFehlt inBetriebGenommen : Bool) : Bool :=
  neuOderWesentlichGeaendert && zeugnisFehlt && inBetriebGenommen

/-- Eine neu errichtete Anlage ohne Prüfzeugnis in Betrieb: strafbar; ohne Neuerrichtung nicht (§ 13 Abs 1 Z 1). -/
example : ohnePruefzeugnisStrafbar true true true = true := rfl
example : ohnePruefzeugnisStrafbar false true true = false := rfl

/-- § 13 Abs 2: Geldstrafe bis zu 25.000 €, in Cent. -/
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

end AustrianLawLean.SalzburgHebeanlagen
