import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Grundverkehrsgesetz 2023 (S.GVG): Zustimmung zu Rechtsgeschäften über land- und forstwirtschaftliche Grundstücke (§§ 7 bis 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Grundverkehrsgesetz 2023, Gesetzesnummer 20001397, Fassung vom 20. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 1 (`LSB40029588`), § 7 (`LSB40029593`), § 8 (`LSB40029594`), § 9 (`LSB40029595`), § 10 (`LSB40029596`).
Die RIS-Fassungen der §§ 7 bis 10 sind nach der RIS-Angabe ab 1. September 2025 gültig (`ab 2025-09-01`).

Zitate (wörtlich, RIS):
* **§ 7 Abs 1 (Einleitung):** „Unter Lebenden abgeschlossene Rechtsgeschäfte, die ein land- oder forstwirtschaftliches Grundstück betreffen, bedürfen zu ihrer vollen Wirksamkeit der Zustimmung der Grundverkehrsbehörde, wenn sie zum Gegenstand haben:“
* **§ 7 Abs 1 Z 1 und Z 2 (Auszug):** „die Übertragung des Eigentums“; „die Einräumung des Fruchtnießungsrechtes gemäß § 509 ABGB oder des Rechtes des Gebrauches gemäß § 504 ABGB“
* **§ 7 Abs 1 Z 4 (Auszug):** „die Bestandgabe von und, mit Ausnahme von Geh-, Fahr-, Bringungs-, Seil- und Leitungsrechten und der Dienstbarkeit der Schiabfahrt, die Einräumung sonstiger Nutzungs- und Benutzungsrechte an a) einer Fläche von mehr als 0,5 ha oder b) Gebäuden (§ 2 Abs 1 Z 2) oder Teilen davon“
* **§ 7 Abs 2 Z 1 lit a (Auszug):** „Rechtsgeschäfte, die zwischen Ehegatten oder eingetragenen Partnern abgeschlossen werden“
* **§ 8 Abs 1 (Einleitung):** „Die nach § 7 erforderliche Zustimmung darf nur erteilt werden, wenn a) das Rechtsgeschäft den Zielen gemäß § 1 Abs 2 nicht widerspricht, oder b) ein öffentliches Interesse an Nutzung auf Grund des Rechtsgeschäfts besteht, welches eine Beeinträchtigung der Ziele des § 1 Abs 2 überwiegt und kein Versagungsgrund gemäß § 9 vorliegt.“
* **§ 9 Abs 1 (Einleitung, Auszug):** „Einem Rechtsgeschäft ist die Zustimmung zu versagen, wenn 1. zu befürchten ist, dass […]“
* **§ 9 Abs 1 Z 6 und Z 7:** „die Gegenleistung den gemäß § 6 ermittelten Wert erheblich überschreitet“; „die Bewirtschaftung entsprechend den Zielen dieses Gesetzes oder bei einem Erwerb zu einem anderen Zweck dessen nachhaltige Verwirklichung nicht gewährleistet ist“
* **§ 9 Abs 2:** „Die Versagungsgründe gemäß Abs 1 Z 1 lit a, b und c, Z 2, 3, 4, 5, 6 sowie 8 sind nicht anzuwenden, wenn ein öffentliches Interesse an der Nutzung auf Grund des Rechtsgeschäfts und allenfalls dafür notwendiger unmittelbar folgender Rechtsgeschäfte besteht, welche die Beeinträchtigung des Schutzzweckes des jeweiligen Versagungsgrundes überwiegt.“
* **§ 10 Abs 1 (Auszug):** „wenigstens durch fünfzehn Jahre ab rechtskräftiger Zustimmung zum Rechtsgeschäft“

## Rechtsprechung

Abgefragt im RIS: Judikatur `Grundverkehrsgesetz` und `Grundverkehr` bei Vwgh (0 Treffer, Stand 20. 12. 2026);
Lvwg nicht abgefragt. Keine Entscheidung zu §§ 7 bis 10 S.GVG gefunden. Die Abfrage ist nicht erschöpfend: nur die
Vwgh-Suche mit den genannten Suchbegriffen wurde gemacht.

## Befunde

* `z7_nicht_ueberwindbar` und `kapitalanlage_nicht_ueberwindbar`: Die Versagungsgründe des § 9 Abs 1 Z 7 und Z 1 lit d
  bleiben auch bei einem öffentlichen Interesse bestehen, weil § 9 Abs 2 sie nicht nennt.
* `oi_hebt_ueberwindbar` und `oi_offen_laesst_offen`: Ein überwindbarer Grund (etwa Großgrundbesitz) wird nur durch ein
  festgestelltes öffentliches Interesse aufgehoben; ist das öffentliche Interesse offen, bleibt er offen.
* `ehegatten_frei` und `wirksam_ohne_pflicht`: Ein Geschäft zwischen Ehegatten braucht keine Zustimmung; die Wirksamkeit
  ist dann `ja`, ohne dass eine Wertung gesetzt sein muss.
* Die Flächengrenze der Bestandgabe (§ 7 Abs 1 Z 4 lit a): mehr als 5 000 m² (0,5 ha) lösen die Pflicht aus, 5 000 m² nicht
  (`beispiel_bestand_unten`, `beispiel_bestand_oben`). Ein Gebäude (lit b) löst sie unabhängig von der Fläche aus.

## Lesarten

* **Lesart (Zuordnung der Versagungsgründe zu § 9 Abs 2):** Der Wortlaut des § 9 Abs 2 nennt Z 1 lit a bis c, Z 2 bis 6
  und Z 8 als überwindbar. Das Modell führt Z 1 lit d und lit e sowie Z 7 als nicht überwindbar. Die Buchstaben sind
  nach dem Wortlaut zugeordnet; dass die Zuordnung das Gesetz vollständig trifft, ist nicht geprüft.
* **Lesart (öffentliches Interesse als Wertung):** Das öffentliche Interesse (§ 8 Abs 1 lit b, § 9 Abs 2) ist eine
  Eingabe der Behörde, nicht vom Modell festgestellt.

## Nicht modelliert

* § 1 Abs 2 (Ziele) als eigene Prüfung; die Zielwidrigkeit ist eine Eingabe (`zielNichtWidersprochen`).
* § 2 (land- und forstwirtschaftliche Grundstücke, Abs 1 Z 1 und Z 2 lit a bis e) und § 4 (Landwirt, Forstwirt): Eingabe `landForstlich`.
* § 6 (Bewertung nach dem Bodenrichtpreis): der Wert der Gegenleistung ist eine Wertung `gegenleistungUeberhoeht`.
* § 7 Abs 1 Z 3, 3a, 5 (Baurecht, Superädifikat, Rechte an juristischen Personen) und § 7 Abs 2 Z 1 lit b bis e und Z 2 bis 15
  (weitere Ausnahmen): nicht modelliert; eine Ausnahme außerhalb der Ehegatten-Regel ist in der Eingabe nicht vorgesehen.
* § 8 Abs 2 und 3 (Beispiele, Beweis): als Eingaben, nicht als Regeln.
* § 9 Abs 1 Z 1 lit a bis e, Z 2 bis 5 und Z 8 als einzelne Regeln: Wertungen je Merkmal; ihr Inhalt ist nicht geprüft.
* § 10 Abs 1 bis 4 (Bewirtschaftungsverpflichtung, Ausnahmen): nicht als Rechenregel modelliert (Dauer und Beginn
  nach der rechtskräftigen Zustimmung ist ein Datum, das im Modell nicht berechnet wird).
* § 11 ff. (Baugrundstücke, Grauer Grundverkehr): anderer Abschnitt, nicht Teil dieses Moduls.
* Antragsfrist und Verfahren (§§ 30 ff.): nicht gelesen; keine Frist ist modelliert.
-/
-- Modultabelle: §§ 7 bis 10 S.GVG (Zustimmung, Versagung, Bewirtschaftung) | `z7_nicht_ueberwindbar`, `oi_hebt_ueberwindbar`, `wirksam_ohne_pflicht`

namespace AustrianLawLean.SbgGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art des Rechtsgeschäfts (§ 7 Abs 1 Z 1, Z 2, Z 4; die übrigen Fälle sind nicht modelliert). -/
inductive Art where
  /-- § 7 Abs 1 Z 1: die Übertragung des Eigentums. -/
  | eigentum
  /-- § 7 Abs 1 Z 2: Einräumung des Fruchtnießungsrechtes oder des Gebrauchsrechtes. -/
  | fruchtnutzGebrauch
  /-- § 7 Abs 1 Z 4: Bestandgabe oder sonstige Nutzungs- und Benutzungsrechte (Schwelle: mehr als 0,5 ha oder Gebäude). -/
  | bestandOderNutzung
  deriving DecidableEq, Repr

/-- Das Rechtsgeschäft nach § 7 Abs 1 (Auszug): Art des Rechts und die Tatsachen, von denen die Zustimmungspflicht abhängt.
    Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Geschaeft where
  /-- Art des Rechts nach § 7 Abs 1 Z 1, Z 2 (Eigentum, Fruchtnießung/Gebrauch) oder Z 4 (Bestandgabe, sonstige Nutzung). -/
  art : Art
  /-- Fläche des Grundstücks in Quadratmetern (Tatsache, für § 7 Abs 1 Z 4 lit a). -/
  flaecheM2 : Nat
  /-- Betrifft das Rechtsgeschäft Gebäude oder Gebäudeteile (§ 2 Abs 1 Z 2; für § 7 Abs 1 Z 4 lit b). -/
  gebaeude : Bool
  /-- Ist das betroffene Grundstück ein land- oder forstwirtschaftliches (§ 2 Abs 1 Z 1, Tatsache)? -/
  landForstlich : Bool
  /-- Geschäft zwischen Ehegatten oder eingetragenen Partnern (§ 7 Abs 2 Z 1 lit a)? -/
  zwischenEhegatten : Bool

/-- Zustimmungspflicht nach § 7 Abs 1 (Tatbestand, nur aus Tatsachen): die Art des Rechts; bei Z 4 zusätzlich
    eine Fläche von mehr als 5 000 m² (0,5 ha) oder ein Gebäude. Der Tatbestand ist ohne Rechtsfrage entschieden. -/
def zustimmungspflichtTatbestand (g : Geschaeft) : Bool :=
  g.landForstlich && match g.art with
    | .eigentum => true
    | .fruchtnutzGebrauch => true
    | .bestandOderNutzung => decide (g.flaecheM2 > 5000) || g.gebaeude

/-- Die Zustimmung ist nach § 7 Abs 2 Z 1 lit a nicht erforderlich, wenn das Geschäft zwischen Ehegatten oder
    eingetragenen Partnern abgeschlossen wird. -/
def zustimmungspflicht (g : Geschaeft) : Bool :=
  zustimmungspflichtTatbestand g && !g.zwischenEhegatten

/-- Die Wertungen der Prüfung nach § 8 Abs 1 und § 9 Abs 1. Jede Wertung steht für ein Merkmal des Gesetzes; die
    Voreinstellung ist nur `offen` (nie `ja` oder `nein`). -/
structure Pruefung where
  /-- § 8 Abs 1 lit a: das Rechtsgeschäft widerspricht den Zielen des § 1 Abs 2 nicht. -/
  zielNichtWidersprochen : Wertung := offen
  /-- § 8 Abs 1 lit b: ein öffentliches Interesse an der Nutzung besteht (und wird als überwiegend beurteilt). -/
  oeffentlichesInteresse : Wertung := offen
  /-- § 9 Abs 1 Z 1 lit a: Bildung oder Vergrößerung von Großgrundbesitz ist zu befürchten. -/
  grossgrundbesitz : Wertung := offen
  /-- § 9 Abs 1 Z 1 lit b: Bildung oder Vergrößerung von Eigenjagdgebieten ohne überwiegendes land- oder forstwirtschaftliches Interesse. -/
  eigenjagd : Wertung := offen
  /-- § 9 Abs 1 Z 1 lit c: der Erwerb dient der Weiterveräußerung mit Gewinn. -/
  gewinnWeiterverkauf : Wertung := offen
  /-- § 9 Abs 1 Z 1 lit d: der Erwerb ist eine bloße Kapitalanlage. -/
  kapitalanlage : Wertung := offen
  /-- § 9 Abs 1 Z 1 lit e: land- oder forstwirtschaftliche Grundstücke werden ohne zureichenden Grund entzogen. -/
  entzug : Wertung := offen
  /-- § 9 Abs 1 Z 2: die verbleibenden Teile reichen für einen leistungsfähigen Betrieb nicht mehr aus. -/
  restteile : Wertung := offen
  /-- § 9 Abs 1 Z 3: die im Zuge einer Zusammenlegung oder Flurbereinigung erzielte günstige Flurverfassung wird ohne stichhaltigen Grund zerstört. -/
  flurverfassung : Wertung := offen
  /-- § 9 Abs 1 Z 4: eine nachteilige Miteigentümerstruktur entsteht. -/
  miteigentum : Wertung := offen
  /-- § 9 Abs 1 Z 5: eine nachteilige Agrarstruktur entsteht. -/
  agrarstruktur : Wertung := offen
  /-- § 9 Abs 1 Z 6: die Gegenleistung überschreitet den nach § 6 ermittelten Wert erheblich. -/
  gegenleistungUeberhoeht : Wertung := offen
  /-- § 9 Abs 1 Z 7: die Bewirtschaftung entsprechend den Zielen ist nicht gewährleistet. -/
  bewirtschaftungNichtGewaehrleistet : Wertung := offen
  /-- § 9 Abs 1 Z 8: ein Eintrittsrecht eines Landwirts ist ausgeübt oder möglich (nicht geprüft, Eingabe). -/
  eintrittsrecht : Wertung := offen

/-- Die Versagungsgründe, die ein öffentliches Interesse nach § 9 Abs 2 überwindet: Z 1 lit a bis c, Z 2 bis 6 und Z 8
    (Z 3 eingeschlossen). -/
def ueberwindbar (p : Pruefung) : Wertung :=
  oder (oder (oder (oder (oder (oder (oder p.grossgrundbesitz p.eigenjagd) p.gewinnWeiterverkauf) p.restteile)
    p.flurverfassung) p.miteigentum) p.agrarstruktur) (oder p.gegenleistungUeberhoeht p.eintrittsrecht)

/-- Die Versagungsgründe, die kein öffentliches Interesse überwindet: Z 1 lit d und lit e sowie Z 7. -/
def nichtUeberwindbar (p : Pruefung) : Wertung :=
  oder (oder p.kapitalanlage p.entzug) p.bewirtschaftungNichtGewaehrleistet

/-- Die Zustimmung ist zu versagen (§ 9 Abs 1 und Abs 2): ein nicht überwindbarer Grund oder ein überwindbarer Grund,
    der ohne öffentliches Interesse gilt. Ein offenes öffentliches Interesse lässt überwindbare Gründe offen. -/
def versagt (p : Pruefung) : Wertung :=
  oder (nichtUeberwindbar p) (und (nicht p.oeffentlichesInteresse) (ueberwindbar p))

/-- Die Zustimmung wird erteilt (§ 8 Abs 1): die Ziele werden nicht widersprochen oder ein öffentliches Interesse besteht,
    und kein Versagungsgrund liegt vor. -/
def zustimmung (p : Pruefung) : Wertung :=
  und (oder p.zielNichtWidersprochen p.oeffentlichesInteresse) (nicht (versagt p))

/-- Wirksamkeit nach § 7 Abs 1 („zu ihrer vollen Wirksamkeit“): ohne Zustimmungspflicht ist das Geschäft ohne Zustimmung
    wirksam; sonst hängt es an der tatsächlichen Erteilung `erteilt` durch die Grundverkehrsbehörde (Eingabe). Dass die
    Voraussetzungen der §§ 8 und 9 erfüllt wären (`zustimmung`), macht das Geschäft nicht wirksam. Schweigen ist nicht
    `nein`: `offen` bleibt `offen`. -/
def wirksam (g : Geschaeft) (erteilt : Wertung) : Wertung :=
  if zustimmungspflicht g then erteilt else ja

/-! ## Sätze -/

/-- Ein `ja` bei Z 7 bleibt bestehen, gleichgültig, was das öffentliche Interesse sagt (§ 9 Abs 2 nennt Z 7 nicht). -/
theorem z7_nicht_ueberwindbar (p : Pruefung) (h : p.bewirtschaftungNichtGewaehrleistet = ja) :
    versagt p = ja := by
  simp only [versagt, nichtUeberwindbar, h]
  cases oder p.kapitalanlage p.entzug <;> rfl

/-- Ein `ja` bei Z 1 lit d (Kapitalanlage) wird durch ein öffentliches Interesse nicht aufgehoben. -/
theorem kapitalanlage_nicht_ueberwindbar (p : Pruefung) (h : p.kapitalanlage = ja) :
    versagt p = ja := by
  simp only [versagt, nichtUeberwindbar, h, oder]

/-- Ein festgestelltes öffentliches Interesse hebt einen überwindbaren Grund auf, wenn kein nicht überwindbarer Grund
    vorliegt (§ 9 Abs 2). -/
theorem oi_hebt_ueberwindbar (p : Pruefung) (hoi : p.oeffentlichesInteresse = ja)
    (hnu : nichtUeberwindbar p = nein) : versagt p = nein := by
  simp only [versagt, hnu, hoi, nicht, und, oder]

/-- Ein offenes öffentliches Interesse lässt einen überwindbaren Grund offen, wenn nichts Nicht-Überwindbares vorliegt. -/
theorem oi_offen_laesst_offen (p : Pruefung) (hgg : p.grossgrundbesitz = ja) (hoi : p.oeffentlichesInteresse = offen)
    (hnu : nichtUeberwindbar p = nein) : versagt p = offen := by
  simp only [versagt, hnu, hoi, hgg, nicht, und, oder, ueberwindbar]

/-- Wenn die Zustimmungspflicht nicht besteht, ist das Geschäft ohne Zustimmung wirksam. -/
theorem wirksam_ohne_pflicht (g : Geschaeft) (e : Wertung) (h : zustimmungspflicht g = false) :
    wirksam g e = ja := by
  simp only [wirksam, h]
  rfl

/-- Die Zustimmungspflicht fällt bei Ehegatten weg, unabhängig von der Fläche. -/
theorem ehegatten_frei (g : Geschaeft) (h : g.zwischenEhegatten = true) : zustimmungspflicht g = false := by
  simp only [zustimmungspflicht, h]
  cases zustimmungspflichtTatbestand g <;> rfl

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Eine Vorlage mit allen Wertungen `nein` (muster für Beispiele); einzelne Merkmale werden darüber gesetzt. -/
def muster : Pruefung :=
  { zielNichtWidersprochen := ja, oeffentlichesInteresse := nein, grossgrundbesitz := nein, eigenjagd := nein,
    gewinnWeiterverkauf := nein, kapitalanlage := nein, entzug := nein, restteile := nein, flurverfassung := nein,
    miteigentum := nein,
    agrarstruktur := nein, gegenleistungUeberhoeht := nein, bewirtschaftungNichtGewaehrleistet := nein,
    eintrittsrecht := nein }

/-- Ein Landgeschäft über 6 000 m² (Eigentum) ohne Gebäude. -/
def beispielEigentum : Geschaeft :=
  { art := .eigentum, flaecheM2 := 6000, gebaeude := false, landForstlich := true, zwischenEhegatten := false }

/-- Bestandgabe über genau 5 000 m² ohne Gebäude: die Schwelle „mehr als 0,5 ha“ wird nicht überschritten. -/
def beispielBestandGrenzeUnten : Geschaeft :=
  { art := .bestandOderNutzung, flaecheM2 := 5000, gebaeude := false, landForstlich := true, zwischenEhegatten := false }

/-- Bestandgabe über 5 001 m²: über der Schwelle, also zustimmungspflichtig. -/
def beispielBestandGrenzeOben : Geschaeft :=
  { art := .bestandOderNutzung, flaecheM2 := 5001, gebaeude := false, landForstlich := true, zwischenEhegatten := false }

/-- Übertragung zwischen Ehegatten: keine Zustimmungspflicht. -/
def beispielEhegatten : Geschaeft :=
  { art := .eigentum, flaecheM2 := 6000, gebaeude := false, landForstlich := true, zwischenEhegatten := true }

/-- Der Beispielfall mit Zielen nicht widersprochen und keinem Versagungsgrund: Zustimmung erteilt. -/
theorem beispiel_erteilt : zustimmung muster = ja := by decide

/-- Der Großgrundbesitz (überwindbar) ohne öffentliches Interesse: versagt. -/
theorem beispiel_versagt_ohne_oi : versagt { muster with grossgrundbesitz := ja } = ja := by decide

/-- Derselbe Großgrundbesitz mit öffentlichem Interesse: nicht versagt, die Zustimmung bleibt erteilbar. -/
theorem beispiel_oi_hebt : versagt { muster with grossgrundbesitz := ja, oeffentlichesInteresse := ja } = nein := by decide

/-- Bewirtschaftung nicht gewährleistet (Z 7): auch mit öffentlichem Interesse versagt. -/
theorem beispiel_z7_bleibt : zustimmung { muster with bewirtschaftungNichtGewaehrleistet := ja, oeffentlichesInteresse := ja } = nein := by
  decide

/-- Ein Erwerb ohne Antwort der Behörde bleibt offen (Schweigen ist nicht `nein`). -/
theorem beispiel_offen_wirksam : wirksam beispielEigentum offen = offen := by decide

/-- Ehegatten: wirksam, ohne dass eine Wertung gesetzt ist. -/
theorem beispiel_ehegatten_wirksam : wirksam beispielEhegatten offen = ja := by decide

/-- Bestandgabe mit 5 000 m²: keine Zustimmungspflicht, wirksam. -/
theorem beispiel_bestand_unten : wirksam beispielBestandGrenzeUnten offen = ja := by decide

/-- Bestandgabe mit 5 001 m²: Zustimmungspflicht, ohne Wertungen offen. -/
theorem beispiel_bestand_oben : wirksam beispielBestandGrenzeOben offen = offen := by decide
theorem beispiel_bestand_erteilt : wirksam beispielBestandGrenzeOben ja = ja := by decide

end AustrianLawLean.SbgGVG.Genehmigung
