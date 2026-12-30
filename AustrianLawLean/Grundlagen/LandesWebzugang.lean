import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Barrierefreie Websites der Länder: Ausnahmen und Antwortfristen (Tirol, Burgenland, Kärnten)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein für drei Landesgesetze, die die Richtlinie (EU) 2016/2102 umsetzen und dieselben Stichtage nennen:
§ 76 Tir. Gleichbehandlungs- und Antidiskriminierungsgesetz (LTI40054526, in Kraft 1. 6. 2026), § 59 Bgld. Gleichbehandlungs- und
Antidiskriminierungsgesetz (LBG40029709, 1. 10. 2026), §§ 46 und 48 Kärntner Landes-Gleichbehandlungsgesetz 2022
(LKT40015919, LKT40015921, 1. 1. 2022). Das Bundesrecht (WZG) steht in `WZG.Barrierefreiheit` und ist ein eigenes Gesetz.

Gemeinsame Stichtage: Dateien mit Büroanwendungsformaten, die „vor dem 23. September 2018 veröffentlicht wurden“, sofern sie
nicht für laufende Verwaltungsverfahren erforderlich sind; aufgezeichnete zeitbasierte Medien „vor dem 23. September 2020“;
geschlossene Bereiche „vor dem 23. September 2019“ veröffentlicht, bis zur grundlegenden Überarbeitung; Archive, die „weder für
laufende Verwaltungsverfahren benötigt werden noch nach dem 23. September 2019 aktualisiert oder überarbeitet wurden“.
Live übertragene zeitbasierte Medien sind immer ausgenommen.

## Befunde

* **Schulen, Kindergärten, Horte: drei Antworten.** Das Burgenland nimmt Inhalte von Schulen, Kindergärten, Kinderkrippen und
  Horten aus (§ 59 Abs 1 Z 9), Kärnten die von Schulen, Kindergärten und Kinderkrippen, ohne die Horte (§ 46 Abs 4 Z 10); beide
  nicht für wesentliche Online-Verwaltungsfunktionen. Tirol kennt in § 76 Abs 1 keine solche Ausnahme.
* **Antwort auf eine Mängelmeldung: zwei Monate oder vier Wochen.** Tirol (§ 76 Abs 3) und Kärnten (§ 48 Abs 2) geben zwei Monate,
  das Burgenland vier Wochen (§ 59 Abs 3).

## Nicht modelliert

* Die Anforderungen selbst (Verordnung, Norm EN 301 549), die Erklärung zur Barrierefreiheit (Mustererklärung), die Überwachung
  und die Beschwerdestelle.
* Ob Karten, Inhalte Dritter, Kulturerbestücke oder eine unverhältnismäßige Belastung vorliegen: Eingaben als Wertung.
* Die Beginnzeitpunkte der Pflicht nach Art der Website (Kärnten: § 78 Abs 4 K-LGlBG 2022).
-/

namespace AustrianLawLean.Grundlagen.LandesWebzugang

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-!
@nicht-modelliert 20001057/p76@LTI40054526/abs1/satz1: Pflichtige Rechtsträger; die Anforderungen selbst nach Abs 2.
@nicht-modelliert 20001057/p76@LTI40054526/abs2: Verordnung und Norm EN 301 549.
@nicht-modelliert 20001057/p76@LTI40054526/abs3/satz1-2: Erklärung zur Barrierefreiheit, Mustererklärung.
@nicht-modelliert 20001057/p76@LTI40054526/abs4: Überwachung und Bericht jedes dritte Jahr, Aufgabe der Beauftragten.
@nicht-modelliert 20001057/p76@LTI40054526/abs5: Beschwerdestelle, Verfahren.
@nicht-modelliert 20001598/p59/abs1/satz1: Pflichtige Rechtsträger.
@nicht-modelliert 20001598/p59/abs2: Verordnung und Norm EN 301 549.
@nicht-modelliert 20001598/p59/abs3/satz1-2: Erklärung zur Barrierefreiheit, Mustererklärung.
@nicht-modelliert 20000387/p46@LKT40015919/abs1: Pflichtige Rechtsträger.
@nicht-modelliert 20000387/p46@LKT40015919/abs2: Hinwirkungspflicht gegenüber finanzierten Rechtsträgern, ohne Rechtsfolge.
@nicht-modelliert 20000387/p46@LKT40015919/abs3: Begriff der mobilen Anwendung.
@nicht-modelliert 20000387/p48@LKT40015921/abs1: Erklärung zur Barrierefreiheit, Mustererklärung.
-/

/-- Die drei Länder dieses Bausteins. -/
inductive Land where
  | tirol
  | burgenland
  | kaernten
  deriving DecidableEq, Repr

/-- Bildungs- und Betreuungseinrichtungen, deren Inhalte im Burgenland (§ 59 Abs 1 Z 9) oder in Kärnten (§ 46 Abs 4 Z 10)
ausgenommen sind. `andere`: keine davon. -/
inductive Einrichtung where
  | schule
  | kindergarten
  | kinderkrippe
  | hort
  | andere
  deriving DecidableEq, Repr

/-- Ein Inhalt einer Website oder mobilen Anwendung. Tatsachen sind Pflichtfelder, Wertungen haben die Voreinstellung `.offen`. -/
structure Inhalt where
  veroeffentlicht : Datum
  letzteAenderung : Datum
  /-- Datei mit einem Büroanwendungsformat. -/
  buerodatei : Bool
  /-- Für laufende Verwaltungsverfahren benötigt. -/
  laufendBenoetigt : Bool
  /-- Aufgezeichnetes zeitbasiertes Medium (Video, Audio). -/
  aufgezeichnet : Bool
  /-- Live übertragenes zeitbasiertes Medium. -/
  live : Bool
  /-- Nur für eine geschlossene Gruppe verfügbar (Extranet, Intranet). -/
  geschlossen : Bool
  grundlegendUeberarbeitet : Bool
  /-- Als Archiv geltender Inhalt. -/
  archiv : Bool
  einrichtung : Einrichtung
  /-- Bezieht sich auf wesentliche Online-Verwaltungsfunktionen. -/
  onlineVerwaltung : Wertung := .offen
  /-- Online-Karte oder Kartendienst (bei Navigationskarten nur, wenn die wesentlichen Informationen barrierefrei
  bereitstehen), Inhalt Dritter ohne Finanzierung und Kontrolle oder Kulturerbestück,
  das nicht barrierefrei gemacht werden kann. -/
  sonstigeAusnahme : Wertung := .offen
  /-- Die Einhaltung würde unverhältnismäßig belasten. -/
  unverhaeltnismaessig : Wertung := .offen

/-- @key 20001057/p76@LTI40054526/abs1/lita
@key 20001057/p76@LTI40054526/abs1/litb
@key 20001057/p76@LTI40054526/abs1/litc
@key 20001057/p76@LTI40054526/abs1/litg
@key 20001057/p76@LTI40054526/abs1/lith
@key 20001598/p59/abs1/z1-3
@key 20001598/p59/abs1/z7-8
@key 20000387/p46@LKT40015919/abs4/z1-3
@key 20000387/p46@LKT40015919/abs4/z7-8
Die Ausnahmen, die am Datum und an der Art des Inhalts hängen (Tir § 76 Abs 1 lit a, b, c, g, h; Bgld § 59 Abs 1 Z 1 bis 3,
7, 8; K § 46 Abs 4 Z 1 bis 3, 7, 8). -/
def ausnahmeNachDatum (i : Inhalt) : Bool :=
  (i.buerodatei && Datum.lt i.veroeffentlicht ⟨2018, 9, 23⟩ && !i.laufendBenoetigt)
  || (i.aufgezeichnet && Datum.lt i.veroeffentlicht ⟨2020, 9, 23⟩)
  || i.live
  || (i.geschlossen && Datum.lt i.veroeffentlicht ⟨2019, 9, 23⟩ && !i.grundlegendUeberarbeitet)
  || (i.archiv && !i.laufendBenoetigt && !Datum.lt ⟨2019, 9, 23⟩ i.letzteAenderung)

/-- @key 20001598/p59/abs1/z9
@key 20000387/p46@LKT40015919/abs4/z10
Gehört die Einrichtung zur Schulausnahme des Landes? Tirol hat keine (§ 76 Abs 1), Kärnten nennt die Horte nicht
(§ 46 Abs 4 Z 10), das Burgenland alle vier (§ 59 Abs 1 Z 9). -/
def schulausnahmeErfasst : Land → Einrichtung → Bool
  | .tirol, _ => false
  | .burgenland, e => e != .andere
  | .kaernten, e => e != .andere && e != .hort

/-- @key 20001057/p76@LTI40054526/abs1/satz2
@key 20001057/p76@LTI40054526/abs1/litd
@key 20001057/p76@LTI40054526/abs1/lite
@key 20001057/p76@LTI40054526/abs1/litf
@key 20001057/p76@LTI40054526/abs1/liti
@key 20001598/p59/abs1/satz2
@key 20001598/p59/abs1/z4-6
@key 20001598/p59/abs1/z10
@key 20000387/p46@LKT40015919/abs4/satz1
@key 20000387/p46@LKT40015919/abs4/z4-6
@key 20000387/p46@LKT40015919/abs4/z9
Ist der Inhalt von der Pflicht zur Barrierefreiheit ausgenommen (Tir § 76 Abs 1 Satz 2, Bgld § 59 Abs 1 Satz 2, K § 46
Abs 4)? -/
def ausgenommen (land : Land) (i : Inhalt) : Wertung :=
  Wertung.oder (Wertung.ofBool (ausnahmeNachDatum i))
    (Wertung.oder (Wertung.und (Wertung.ofBool (schulausnahmeErfasst land i.einrichtung)) (Wertung.nicht i.onlineVerwaltung))
      (Wertung.oder i.sonstigeAusnahme i.unverhaeltnismaessig))

/-- @key 20001057/p76@LTI40054526/abs3/satz3-4
@key 20001598/p59/abs3/satz3-4
@key 20000387/p48@LKT40015921/abs2
Die Frist für die Antwort auf eine Mängelmeldung oder eine Anfrage zu ausgenommenen Inhalten: letzter Tag nach dem Eingang,
ohne Verschiebung auf einen Werktag (Lesart: ob sich diese Höchstfrist an einem freien Tag verlängert, sagt kein Text). -/
def antwortEnde (land : Land) (eingang : Datum) : Datum :=
  match land with
  | .burgenland => Datum.plusTage eingang 28
  | _ => Datum.plusMonate eingang 2

/-- Ein Beispielinhalt ohne jede Ausnahme. -/
def beispielInhalt (veroeffentlicht : Datum) : Inhalt :=
  { veroeffentlicht := veroeffentlicht, letzteAenderung := veroeffentlicht, buerodatei := false, laufendBenoetigt := false,
    aufgezeichnet := false, live := false, geschlossen := false, grundlegendUeberarbeitet := false, archiv := false,
    einrichtung := .andere, onlineVerwaltung := .nein, sonstigeAusnahme := .nein, unverhaeltnismaessig := .nein }

/-- Eine Bürodatei ist bis zum 22. September 2018 ausgenommen, am Stichtag nicht mehr. -/
example : ausgenommen .tirol { beispielInhalt ⟨2018, 9, 22⟩ with buerodatei := true } = .ja := by decide
example : ausgenommen .tirol { beispielInhalt ⟨2018, 9, 23⟩ with buerodatei := true } = .nein := by decide
/-- Aufgezeichnete Medien: Stichtag 23. September 2020. -/
example : ausgenommen .kaernten { beispielInhalt ⟨2020, 9, 22⟩ with aufgezeichnet := true } = .ja := by decide
example : ausgenommen .kaernten { beispielInhalt ⟨2020, 9, 23⟩ with aufgezeichnet := true } = .nein := by decide
/-- Intranet: Stichtag 23. September 2019, und nur bis zur grundlegenden Überarbeitung. -/
example : ausgenommen .burgenland { beispielInhalt ⟨2019, 9, 22⟩ with geschlossen := true } = .ja := by decide
example : ausgenommen .burgenland { beispielInhalt ⟨2019, 9, 23⟩ with geschlossen := true } = .nein := by decide
example : ausgenommen .burgenland
    { beispielInhalt ⟨2019, 9, 22⟩ with geschlossen := true, grundlegendUeberarbeitet := true } = .nein := by decide
/-- Archiv: Eine Änderung am 23. September 2019 schadet nicht („nach dem“), eine am 24. schon. -/
example : ausgenommen .tirol
    { beispielInhalt ⟨2019, 1, 1⟩ with archiv := true, letzteAenderung := ⟨2019, 9, 23⟩ } = .ja := by decide
example : ausgenommen .tirol
    { beispielInhalt ⟨2019, 1, 1⟩ with archiv := true, letzteAenderung := ⟨2019, 9, 24⟩ } = .nein := by decide

/-- **Satz (Schulausnahme):** Für einen Hort ohne andere Ausnahme und ohne Online-Verwaltung gilt die Pflicht in Tirol und
Kärnten, im Burgenland nicht. Ausgewiesen: entfaltet nur die Definition. -/
theorem hort_nur_im_burgenland_ausgenommen (d : Datum) :
    ausgenommen .burgenland { beispielInhalt d with einrichtung := .hort } = .ja ∧
    ausgenommen .kaernten { beispielInhalt d with einrichtung := .hort } = .nein ∧
    ausgenommen .tirol { beispielInhalt d with einrichtung := .hort } = .nein :=
  ⟨rfl, rfl, rfl⟩

example : ausgenommen .burgenland { beispielInhalt ⟨2026, 1, 1⟩ with einrichtung := .hort } = .ja :=
  (hort_nur_im_burgenland_ausgenommen ⟨2026, 1, 1⟩).1

/-- **Satz (wesentliche Online-Verwaltung):** Die Schulausnahme hilft in keinem Land, wenn der Inhalt eine wesentliche
Online-Verwaltungsfunktion betrifft. -/
theorem onlineverwaltung_hebt_schulausnahme_auf (land : Land) (e : Einrichtung) (d : Datum) :
    ausgenommen land { beispielInhalt d with einrichtung := e, onlineVerwaltung := .ja } = .nein := by
  cases land <;> cases e <;> rfl

example : ausgenommen .burgenland
    { beispielInhalt ⟨2026, 1, 1⟩ with einrichtung := .schule, onlineVerwaltung := .ja } = .nein :=
  onlineverwaltung_hebt_schulausnahme_auf .burgenland .schule ⟨2026, 1, 1⟩

/-- Vier Wochen gegen zwei Monate nach demselben Eingang. -/
example : antwortEnde .burgenland ⟨2027, 1, 4⟩ = ⟨2027, 2, 1⟩ ∧ antwortEnde .tirol ⟨2027, 1, 4⟩ = ⟨2027, 3, 4⟩ := by decide +kernel

end AustrianLawLean.Grundlagen.LandesWebzugang
