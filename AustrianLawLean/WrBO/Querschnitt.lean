import AustrianLawLean.Grundlagen.Bauen

/-!
# Bauordnung für Wien: Gartenhaus, Schwimmbecken, Photovoltaik, Carport, Einfriedung

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. § 60: LWI40016441, § 62: LWI40018195,
§ 62a: LWI40018196. Wien ist für diese fünf Vorhaben vollständig erfasst (§§ 60, 62, 62a); der Rest
der Bauordnung ist in `stand.json` als `offen` vermerkt.

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

§ 62a Abs 1 BO für Wien: „Bei folgenden Bauführungen ist weder eine Baubewilligung noch eine
Bauanzeige erforderlich: 1. die nicht unter §§ 60, 61 und 62 fallenden Bauvorhaben, […] 5. Gartenhäuschen,
Lauben, Saletteln, Geräte- und Werkzeughütten und dergleichen mit einer Grundfläche von höchstens
12 m² und einer Gebäudehöhe beziehungsweise lotrecht zur bebauten Fläche gemessenen Höhe von
höchstens 2,50 m im Bauland in der Höhenlage des angrenzenden Geländes, auf Grundflächen für
Badehütten und im Erholungsgebiet – Sport- und Spielplätze; […] 13. Flugdächer mit einer bebauten
Fläche von höchstens 25 m² und einer lotrecht zur bebauten Fläche gemessenen Höhe von höchstens
2,50 m auf unmittelbar bebaubaren Flächen, ausgenommen in Schutzzonen und Gebieten mit Bausperre;
[…] 21. Einfriedungen bis zu einer Höhe von 2,50 m, soweit sie nicht gegen öffentliche
Verkehrsflächen, Friedhöfe oder Grundflächen für öffentliche Zwecke gerichtet sind; […]
22. Schwimmbecken mit einem Abstand von mindestens 3 m von Nachbargrenzen bis zu einem Ausmaß von
60 m 3 Rauminhalt im Bauland in der Höhenlage des angrenzenden Geländes, sofern der oberste
Abschluss des Beckens nicht mehr als 1,50 m über dem angrenzenden Gelände liegt; […]
24a. Fotovoltaikanlagen, sofern sie nicht einer Genehmigungspflicht gemäß § 60 Abs. 1 lit. j
unterliegen;“

§ 62a Abs 2 und 3: „(2) Der Bauherr hat sich zur Ausführung aller bewilligungsfreier Bauvorhaben nach
Abs. 1 Z 2 bis 36, soweit dafür ein wesentliches Maß bautechnischer Kenntnisse erforderlich ist,
eines Bauführers zu bedienen, […] (3) Anlagen nach Abs. 1 müssen den Bauvorschriften einschließlich
der Bebauungsvorschriften entsprechen und sind andernfalls zu beseitigen; […]“

§ 60 Abs 1 lit b: „Die Errichtung aller sonstigen Bauwerke über und unter der Erde, zu deren
Herstellung ein wesentliches Maß bautechnischer Kenntnisse erforderlich ist, die mit dem Boden in
eine kraftschlüssige Verbindung gebracht werden und wegen ihrer Beschaffenheit geeignet sind,
öffentliche Rücksichten zu berühren. Öffentliche Rücksichten werden, unbeschadet des § 62a Abs. 1
Z 21 zweiter Halbsatz, jedenfalls berührt, wenn Einfriedungen gegen öffentliche Verkehrsflächen,
Friedhöfe und Grundflächen für öffentliche Zwecke errichtet werden.“

§ 60 Abs 1 lit j: „Die Errichtung von Fotovoltaikanlagen sowie die Anbringung von
Fotovoltaikanlagen an Gebäuden 1. im Grünland-Schutzgebiet oder in Gebieten mit Bausperre; 2. in
Schutzzonen nur dann, wenn sie keiner elektrizitätsrechtlichen Anzeige- oder Bewilligungspflicht
unterliegen; 3. außerhalb vom Grünland-Schutzgebiet oder Gebieten mit Bausperre, wenn sie eine
Engpassleistung von mehr als 15 kW aufweisen und aa) keiner elektrizitätsrechtlichen Anzeige- oder
Bewilligungspflicht oder bb) nicht eisenbahnrechtlichen, gewerberechtlichen, bergbaurechtlichen,
luftfahrtrechtlichen, schifffahrtrechtlichen oder abfallrechtlichen Bestimmungen unterliegen.“

(Die Bewilligungspflicht für Neubauten und sonstige Bauwerke steht in § 60 Abs 1 lit a und b; die
Bauanzeige nach § 62 betrifft Änderungen und Instandsetzungen und keines der fünf Vorhaben.)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur` mit den Kurzbezeichnungen „BO für Wien §62a“, „BO für Wien §60“,
„BauO Wien §62a“, „BauO Wien §60“, „BO Wien §62a“): keine Treffer. Es wird daher keine Rechtsprechung
übernommen.

## Befunde

* **Kein Verfahren dazwischen (`nie_anzeige_oder_mitteilung`):** Für diese fünf Vorhaben kennt Wien
  nur zwei Ausgänge: Baubewilligung oder frei (oder `none`, wo das Modell nichts sagt). Eine
  Bauanzeige oder ein vereinfachtes Verfahren gibt es hier nicht.
* **Gartenhaus an der Grenze (`gartenhaus_randfaelle`, `gartenhaus_frei_monoton`):** Genau 12 m²
  und genau 2,50 m sind frei („höchstens“, also `≤`); schon 1 dm² mehr oder 1 cm mehr Höhe macht es
  bewilligungspflichtig. Kleiner oder niedriger macht es nie bewilligungspflichtig.
* **Schutzzone ändert beim Gartenhaus nichts (`gartenhaus_schutzzone_egal`):** Anders als Flugdächer
  (Z 13), Antennen (Z 24) oder Ziergegenstände (Z 25) kennt Z 5 keine Ausnahme für Schutzzonen. Die
  Bauvorschriften (Bebauungsplan, Schutzzone im Bebauungsplan) gelten nach § 62a Abs 3 trotzdem.
* **Pool (`pool_randfaelle`):** Frei nur im Bauland, geländegleich, mit mindestens 3 m Abstand zur
  Nachbargrenze, bis höchstens 60 m³ und höchstens 1,50 m über dem Gelände (`pool_frei_nur_wenn`).
* **Photovoltaik (`pv_bis_15kw_ausserhalb_schutzgebiet_frei`, `pv_schutzzone_ohne_elektrorecht`):**
  Bis einschließlich 15 kW Engpassleistung ist eine Anlage außerhalb von Grünland-Schutzgebiet und
  Bausperre baurechtlich frei, in der Schutzzone aber nur, wenn sie ohnehin elektrizitätsrechtlich
  anzeige- oder bewilligungspflichtig ist.
* **Photovoltaik über 15 kW: „weder noch“ (`pvBewilligungspflichtig`, Verwaltungspraxis):** Der Text von
  § 60 Abs 1 lit j Z 3 verknüpft aa) und bb) mit „oder“, beide stehen verneint („keiner … oder nicht …
  unterliegen“). Das Modell liest das als „weder noch“: bewilligungspflichtig ist die Anlage über 15 kW
  außerhalb von Grünland-Schutzgebiet und Bausperre nur, wenn sie weder einer elektrizitätsrechtlichen Pflicht
  noch den übrigen Fachrechten unterliegt. Das ist die Lesart der Baubehörde: Die Richtlinie der MA 37
  (Magistrat der Stadt Wien, „Errichtung von Fotovoltaikanlagen (PV-Anlagen)“, MA 37 - 138420-2024, Wien,
  10. Juli 2026, Punkt 1.3, „subsidiäre Bewilligungspflicht“) sagt: „Unterliegt eine PV-Anlage einer Anzeige-
  oder Bewilligungspflicht gemäß WElWG 2005 […], so ist diese bewilligungsfrei gemäß BO. - Unterliegt eine
  PV-Anlage eisenbahnrechtlichen, gewerberechtlichen, bergbaurechtlichen, luftfahrtrechtlichen,
  schifffahrtrechtlichen oder abfallrechtlichen Bestimmungen, so ist diese bewilligungsfrei gemäß BO.“ Es
  genügt also eines von beiden. Die Richtlinie ist eine Verwaltungsrichtlinie, eine Auslegungsquelle ohne Rang (`Grundlagen.Auslegungsquellen`), und bindet die
  Gerichte nicht; **das Modell stützt diese Annahme nur auf sie**;
  Rechtsprechung (VwGH, LVwG Wien) und Materialien dazu fanden sich nicht. Die wörtliche Lesart („nicht beiden
  zugleich“) würde eine nach dem Elektrizitätsrecht ohnehin genehmigungspflichtige Anlage nur dann freistellen,
  wenn sie zugleich einem weiteren Fachrecht unterliegt; das widerspräche dem Zweck der Ausnahme (keine
  Doppelgenehmigung) und der parallelen Z 2.
* **Einfriedung (`einfriedung_gegen_oeffentlich_immer_bewilligung`):** Gegen öffentliche
  Verkehrsflächen ist jede Einfriedung bewilligungspflichtig, gleich wie niedrig.

## Nicht modelliert

* Engpassleistung gegenüber Spitzenleistung (kWp): Der Wert `leistung` wird als Engpassleistung gelesen.
* Gartenhaus auf Grundflächen für Badehütten und im Erholungsgebiet – Sport- und Spielplätze (Z 5):
  Das Modell antwortet nur im Bauland; sonst `none`. Ebenso Schwimmbecken außerhalb des Baulands.
* Der Ersatz abgebrochener Einfriedungen (Z 21 zweiter Halbsatz), Flugdächer in Schutzzonen mit
  Gebrauchsabgabe (Abs 1a), die Bauführerpflicht (§ 62a Abs 2), der Auftrag zur Beseitigung bei
  Verstoß gegen Bauvorschriften (Abs 3), Ausnahmebewilligung (Abs 3a).
* Ob ein Gartenhaus oder Flugdach über der Freigrenze ein „Gebäude“ nach § 60 Abs 1 lit a ist oder
  ein sonstiges Bauwerk nach lit b: Das Modell nimmt in beiden Fällen die Bewilligungspflicht an
  (Anwendung von lit a und b; die Einordnung ist ein unbestimmter Rechtsbegriff). Dasselbe gilt für
  Einfriedungen über 2,50 m, Schwimmbecken außerhalb der Freigrenze und Flugdächer außerhalb der
  Freigrenze oder in Schutzzonen: Das Modell unterstellt, dass die Merkmale des § 60 Abs 1 lit b
  vorliegen (wesentliches Maß bautechnischer Kenntnisse, kraftschlüssige Verbindung mit dem Boden,
  Berührung öffentlicher Rücksichten), und prüft sie nicht.
* Rankhilfen, Terrassen, Gartengriller (Z 14, 16) und alle übrigen Vorhaben des § 62a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 62, 62a BO für Wien (Gartenhaus, Pool, PV, Carport, Einfriedung vollständig) | `gartenhaus_randfaelle`, `gartenhaus_frei_monoton`, `pool_frei_nur_wenn`, `pv_bis_15kw_ausserhalb_schutzgebiet_frei`, `nie_anzeige_oder_mitteilung`

namespace AustrianLawLean.WrBO

open Grundlagen.Bauen

/-- § 62a Abs 1 Z 5: Gartenhäuschen, Lauben, Geräte- und Werkzeughütten bis höchstens 12 m² und
    höchstens 2,50 m Höhe im Bauland in der Höhenlage des angrenzenden Geländes sind frei. -/
def gartenhausFrei (grundflaeche hoehe : Nat) (l : Lage) : Bool :=
  l.widmung == .bauland && l.gelaendegleich && grundflaeche ≤ qm 12 && hoehe ≤ 250

/-- § 62a Abs 1 Z 22: Schwimmbecken im Bauland, geländegleich, mindestens 3 m von Nachbargrenzen, bis
    höchstens 60 m³, oberster Abschluss höchstens 1,50 m über dem Gelände. -/
def beckenFrei (volumen hoeheUeberGelaende : Nat) (l : Lage) : Bool :=
  l.widmung == .bauland && l.gelaendegleich && meter 3 ≤ l.nachbarabstand &&
    volumen ≤ kubikmeter 60 && hoeheUeberGelaende ≤ 150

/-- § 62a Abs 1 Z 13: Flugdächer bis höchstens 25 m² bebaute Fläche und höchstens 2,50 m Höhe auf
    unmittelbar bebaubaren Flächen, nicht in Schutzzonen und Gebieten mit Bausperre. -/
def flugdachFrei (flaeche hoehe : Nat) (l : Lage) : Bool :=
  flaeche ≤ qm 25 && hoehe ≤ 250 && l.unmittelbarBebaubar && !l.schutzzone && !l.bausperre

/-- § 62a Abs 1 Z 21 und § 60 Abs 1 lit b: Einfriedungen bis 2,50 m sind frei, soweit sie nicht gegen
    öffentliche Verkehrsflächen, Friedhöfe oder Grundflächen für öffentliche Zwecke gerichtet sind
    (dort sind öffentliche Rücksichten „jedenfalls“ berührt). -/
def einfriedungFrei (hoehe : Nat) (l : Lage) : Bool :=
  hoehe ≤ 250 && !l.gegenOeffentlicheFlaeche

/-- § 60 Abs 1 lit j: Ist die Fotovoltaikanlage bewilligungspflichtig? Z 1: im Grünland-Schutzgebiet
    oder in Gebieten mit Bausperre; Z 2: in Schutzzonen, wenn keine elektrizitätsrechtliche Anzeige-
    oder Bewilligungspflicht besteht; Z 3: sonst bei mehr als 15 kW Engpassleistung, wenn aa) keine
    elektrizitätsrechtliche Pflicht besteht und bb) nicht die übrigen Fachrechte gelten (Lesart
    „weder noch“, so die Richtlinie der MA 37, siehe „Befunde“). -/
def pvBewilligungspflichtig (p : Photovoltaik) (l : Lage) : Bool :=
  (l.gruenlandSchutzgebiet || l.bausperre) ||
  (l.schutzzone && !l.elektrizitaetsrecht) ||
  (!(l.gruenlandSchutzgebiet || l.bausperre) && kilowatt 15 < p.leistung &&
    (!l.elektrizitaetsrecht && !l.sonstigesFachrecht))

/-- Was verlangt die Bauordnung für Wien für das Vorhaben (§§ 60, 62, 62a)? `none`: nicht
    modelliert (Gartenhaus und Schwimmbecken außerhalb des Baulands). -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  match v with
  | .gartenhaus f h _ _ =>
      if l.widmung != .bauland then none
      else some (if gartenhausFrei f h l then .frei else .bewilligung)
  | .schwimmbecken vol _ _ hoeheUeber =>
      if l.widmung != .bauland then none
      else some (if beckenFrei vol hoeheUeber l then .frei else .bewilligung)
  | .photovoltaik p => some (if pvBewilligungspflichtig p l then .bewilligung else .frei)
  | .carport f h => some (if flugdachFrei f h l then .frei else .bewilligung)
  | .einfriedung h _ _ => some (if einfriedungFrei h l then .frei else .bewilligung)

/-- Randfälle beim Gartenhaus im Hausgarten: genau 12 m² und 2,50 m sind frei, 1 dm² mehr Fläche oder
    1 cm mehr Höhe nicht. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 12) 250 300 true) Lage.hausgarten = some .frei ∧
    verfahren (.gartenhaus (qm 12 + 1) 250 300 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 12) 251 300 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = some .frei := by
  decide

/-- Kleiner oder niedriger macht ein freies Gartenhaus nie bewilligungspflichtig (Monotonie). -/
theorem gartenhaus_frei_monoton (f h f' h' : Nat) (l : Lage) (hf : f' ≤ f) (hh : h' ≤ h)
    (hfrei : gartenhausFrei f h l = true) : gartenhausFrei f' h' l = true := by
  simp only [gartenhausFrei, Bool.and_eq_true, decide_eq_true_eq] at hfrei ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hfrei
  exact ⟨⟨⟨h1, h2⟩, by omega⟩, by omega⟩

/-- Die Schutzzone ändert beim Gartenhaus nichts (Z 5 kennt keine Ausnahme für Schutzzonen). -/
theorem gartenhaus_schutzzone_egal (f h a : Nat) (d : Bool) (l : Lage) (s : Bool) :
    verfahren (.gartenhaus f h a d) { l with schutzzone := s } = verfahren (.gartenhaus f h a d) l := by
  simp [verfahren, gartenhausFrei]

/-- Ein Schwimmbecken ist nur dann frei, wenn alle Voraussetzungen der Z 22 zugleich vorliegen. -/
theorem pool_frei_nur_wenn (vol w t hoehe : Nat) (l : Lage)
    (h : verfahren (.schwimmbecken vol w t hoehe) l = some .frei) :
    l.widmung = .bauland ∧ l.gelaendegleich = true ∧ meter 3 ≤ l.nachbarabstand ∧
      vol ≤ kubikmeter 60 ∧ hoehe ≤ 150 := by
  unfold verfahren at h
  by_cases hw : (l.widmung != .bauland) = true
  · simp [hw] at h
  · by_cases hb : beckenFrei vol hoehe l = true
    · simp only [beckenFrei, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hb
      obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hb
      exact ⟨h1, h2, h3, h4, h5⟩
    · simp [hw, hb] at h

/-- Randfälle beim Schwimmbecken im Hausgarten (40 m³, 5 m Abstand): genau 60 m³ und genau 1,50 m
    Höhe sind frei, 1 Liter mehr nicht; bei 2,99 m Abstand nicht. -/
theorem pool_randfaelle :
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 140 0) Lage.hausgarten = some .frei ∧
    verfahren (.schwimmbecken (kubikmeter 60) (qm 30) 140 150) Lage.hausgarten = some .frei ∧
    verfahren (.schwimmbecken (kubikmeter 60 + 1) (qm 30) 140 150) Lage.hausgarten
      = some .bewilligung ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 140 151) Lage.hausgarten
      = some .bewilligung ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 140 0)
      { Lage.hausgarten with nachbarabstand := meter 3 - 1 } = some .bewilligung ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 140 0)
      { Lage.hausgarten with nachbarabstand := meter 3 } = some .frei := by
  decide

/-- Außerhalb des Baulands antwortet das Modell ehrlich mit `none` (nicht mit „frei“). -/
theorem pool_gruenland_nicht_modelliert :
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 140 0)
      { Lage.hausgarten with widmung := .gruenland } = none := by
  decide

/-- Bis einschließlich 15 kW Engpassleistung ist eine Photovoltaikanlage außerhalb von
    Grünland-Schutzgebiet, Bausperre und Schutzzone baurechtlich frei (Z 3 verlangt „mehr als 15 kW“). -/
theorem pv_bis_15kw_ausserhalb_schutzgebiet_frei (p : Photovoltaik) (l : Lage)
    (h : p.leistung ≤ kilowatt 15) (h1 : l.gruenlandSchutzgebiet = false) (h2 : l.bausperre = false)
    (h3 : l.schutzzone = false) : verfahren (.photovoltaik p) l = some .frei := by
  simp only [verfahren, pvBewilligungspflichtig, h1, h2, h3]
  have : ¬ kilowatt 15 < p.leistung := by omega
  simp [this]

/-- In der Schutzzone ist eine Photovoltaikanlage ohne elektrizitätsrechtliche Pflicht
    bewilligungspflichtig, auch wenn sie nur 5 kW hat; mit elektrizitätsrechtlicher Pflicht (und bis
    15 kW) ist sie baurechtlich frei. -/
theorem pv_schutzzone_ohne_elektrorecht :
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with schutzzone := true } = some .bewilligung ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with schutzzone := true, elektrizitaetsrecht := true } = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 15, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 15 + 1, true, 100, true⟩) Lage.hausgarten
      = some .bewilligung ∧
    verfahren (.photovoltaik ⟨kilowatt 15 + 1, true, 100, true⟩)
      { Lage.hausgarten with elektrizitaetsrecht := true, sonstigesFachrecht := true }
      = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 20, true, 100, true⟩)
      { Lage.hausgarten with elektrizitaetsrecht := true } = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 20, true, 100, true⟩)
      { Lage.hausgarten with sonstigesFachrecht := true } = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with bausperre := true } = some .bewilligung := by
  decide

/-- Gegen öffentliche Verkehrsflächen, Friedhöfe und Grundflächen für öffentliche Zwecke ist jede
    Einfriedung bewilligungspflichtig, gleich wie niedrig (§ 60 Abs 1 lit b, soweit deren Merkmale
    vorliegen; siehe „Nicht modelliert“). -/
theorem einfriedung_gegen_oeffentlich_immer_bewilligung (h s : Nat) (m : Bool) (l : Lage)
    (hg : l.gegenOeffentlicheFlaeche = true) :
    verfahren (.einfriedung h s m) l = some .bewilligung := by
  simp [verfahren, einfriedungFrei, hg]

/-- Nicht gegen öffentliche Flächen gerichtet ist die Einfriedung bis 2,50 m frei, darüber
    bewilligungspflichtig (§ 62a Abs 1 Z 21). -/
theorem einfriedung_sonst_grenze_250 (h s : Nat) (m : Bool) (l : Lage)
    (hg : l.gegenOeffentlicheFlaeche = false) :
    verfahren (.einfriedung h s m) l = some (if h ≤ 250 then .frei else .bewilligung) := by
  simp [verfahren, einfriedungFrei, hg]

/-- Randfälle bei Einfriedung und Carport (Flugdach): 2,50 m und 25 m² sind frei, darüber nicht; in der
    Schutzzone ist auch ein kleines Flugdach nicht frei. -/
theorem einfriedung_carport_randfaelle :
    verfahren (.einfriedung 250 30 false) Lage.hausgarten = some .frei ∧
    verfahren (.einfriedung 251 30 false) Lage.hausgarten = some .bewilligung ∧
    verfahren (.einfriedung 100 30 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .bewilligung ∧
    verfahren (.carport (qm 25) 250) Lage.hausgarten = some .frei ∧
    verfahren (.carport (qm 25 + 1) 250) Lage.hausgarten = some .bewilligung ∧
    verfahren (.carport (qm 15) 250) { Lage.hausgarten with schutzzone := true }
      = some .bewilligung := by
  decide

/-- Für diese fünf Vorhaben kennt Wien nur Baubewilligung oder frei (oder `none` außerhalb des
    Baulands bei Gartenhaus und Schwimmbecken): nie Anzeige, Mitteilung oder vereinfachtes Verfahren. -/
theorem nie_anzeige_oder_mitteilung (v : Vorhaben) (l : Lage) :
    verfahren v l = none ∨ verfahren v l = some .frei ∨ verfahren v l = some .bewilligung := by
  cases v <;> simp only [verfahren] <;> split <;> simp <;> split <;> simp

end AustrianLawLean.WrBO
