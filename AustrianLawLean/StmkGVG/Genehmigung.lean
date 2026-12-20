import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Grundverkehrsgesetz (StGVG): Genehmigungspflicht, Ausnahmen und Voraussetzungen (§§ 5 bis 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Grundverkehrsgesetz, Gesetzesnummer 20000924, Fassung vom 20. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 2 (`LST40031119`), § 3 (`LST40018864`), § 5 (`LST40031121`), § 6 (`LST40031122`), § 7 (`LST40031123`),
§ 8 (`LST40031124`). Die Fassungen tragen die Änderungen LGBl. Nr. 47/2015 und LGBl. Nr. 79/2023.
Dieses Modul behandelt den ersten Abschnitt (land- und forstwirtschaftliche Grundstücke). § 8a (Kundmachungsverfahren) ist
nicht gelesen.

Zitate (wörtlich, RIS):
* **§ 5 Abs 1 (Einleitung):** „Folgende Rechtsgeschäfte sind genehmigungspflichtig:“
* **§ 5 Abs 1 Z 4:** „die Verpachtung, wenn das land- und forstwirtschaftliche Grundstück das Ausmaß von zwei Hektar übersteigt
  und die Pachtdauer mehr als 20 Jahre beträgt“
* **§ 5 Abs 2:** „Bei der Bestimmung des Ausmaßes des Grundstückes (Abs. 1 Z 4) sind allenfalls mehrere, im räumlichen
  Zusammenhang stehende Pachtverträge zu berücksichtigen.“
* **§ 6 Abs 1 Z 5 (Einleitung und lit a):** „übertragen werden: a) zwischen Ehegatten, zwischen Lebensgefährtinnen/Lebensgefährten
  oder eingetragenen Partnerinnen/Partnern;“
* **§ 6 Abs 1 Z 5 lit b und c (Auszug):** „zwischen Verwandten in gerader Linie“; „zwischen Verwandten zweiten und dritten Grades
  in der Seitenlinie“
* **§ 6 Abs 1 Z 7:** „ein Gesamtausmaß von 3.000 m² nicht überschreiten. Bei der Feststellung des Gesamtausmaßes sind
  unmittelbar an dieses Grundstück angrenzende, in den letzten 7 Jahren von derselben Käuferin/vom selben Käufer erworbene
  Grundstücke miteinzubeziehen.“
* **§ 7 Abs 1 (Auszug):** „hat die Genehmigung binnen einem Monat ab Vertragsabschluss bei der Grundverkehrsbehörde zu beantragen“
* **§ 8 Abs 1 (Einleitung):** „Die Genehmigung ist zu erteilen, wenn“
* **§ 8 Abs 1 Z 1 (Auszug):** „die Erwerberin/der Erwerber Landwirtin/Landwirt ist, sie/er glaubhaft macht, dass das Grundstück
  ordnungsgemäß bewirtschaftet wird“
* **§ 8 Abs 1 Z 2 (Auszug):** „sich im Rahmen des Kundmachungsverfahrens (§ 8a) keine Landwirtin/kein Landwirt meldet“
* **§ 8 Abs 4 (Einleitung):** „ist ein Rechtsgeschäft dennoch zu genehmigen, wenn“
* **§ 8 Abs 5 (Auszug):** „wenn diese eine Fläche von mindestens 2 Hektar umfassen und […] mehr als 1/3 jener landwirtschaftlicher
  Flächen darstellen“

## Rechtsprechung

Abgefragt im RIS: Judikatur `Grundverkehr` bei Vwgh (0 Treffer, Stand 20. 12. 2026). Bei Lvwg zwei Treffer zum Suchbegriff
`Grundverkehr`; der gelesene erste betrifft § 17 Abs 5 GVG Stmk 1993 (Verwaltungsabgabe), der zweite ist nicht gelesen.
Keine Entscheidung zu den modellierten Bestimmungen gefunden.

## Befunde

* `beispiel_pacht_grenzen`: Die Verpachtung ist erst bei mehr als 2 ha und mehr als 20 Jahren genehmigungspflichtig; genau
  20 000 m² oder genau 240 Monate lösen die Pflicht nicht aus.
* `familienausnahme_nur_eigentum`: Die Familienausnahme nach § 6 Abs 1 Z 5 betrifft nur ein Übertragen; eine Verpachtung
  unter Verwandten bleibt genehmigungspflichtig (`beispiel_verpachtung_familie`).
* `beispiel_gesamtausmass_grenze`: Die Ausnahme nach § 6 Abs 1 Z 7 gilt bis einschließlich 3 000 m² Gesamtausmaß; Zukäufe der letzten
  sieben Jahre an angrenzenden Grundstücken zählen mit (`beispiel_gesamtausmass_grenze`).
* `beispiel_wesentlich_drittel`: „mehr als 1/3“ heißt, dass genau ein Drittel nicht genügt.
* `abs4_offen_bei_offen`: Die Pachtausnahme des § 8 Abs 4 greift nur, wenn die Voraussetzungen des § 8 Abs 1 nicht vorliegen;
  ist das offen, bleibt auch die Ausnahme offen.

## Lesarten

* **Lesart (Z 1 und Z 2 des § 8 Abs 1 als Alternativen):** Der Wortlaut „wenn 1. … 2. …“ wird als Alternative gelesen: die
  Genehmigung ist zu erteilen, wenn Z 1 oder Z 2 vorliegt. Das Modell trägt das im Ergebnistyp (`abs1`).
* **Lesart (Antragsfrist „binnen einem Monat“):** Die Frist endet am gleichen Tag des Folgemonats (`Datum.plusMonate`); ob bei
  einem kürzeren Monat der letzte Tag des Monats gilt, ist eine Zählweise-Annahme, nicht geprüft. Die Verschiebung nach § 33
  Abs 2 AVG ist als Lesart geführt (`rechtzeitigMitOderOhneVerschiebung` liefert `offen` dazwischen).
* **Lesart (Familienausnahme):** „übertragen werden“ bezieht sich nur auf die Übertragung des Eigentums (Z 5 zählt nur die
  Übertragung auf); das Modell führt Übertragung als `eigentum` und schließt die Verpachtung aus.

## Nicht modelliert

* § 2 und § 3 (Geltungsbereich, Katastralgemeinden, Verordnung nach § 3 Abs 2): Eingabe `landForstlich`; die Ausnahme der
  Katastralgemeinden ist nicht geprüft.
* § 5 Abs 1 Z 1 bis 3 und Z 5 (Baurecht, Überlassung mit Beeinträchtigung): als Tatbestand vereinfacht (Z 3 ist die
  Einräumung des Rechts, auf fremdem Grund zu bauen, nicht modelliert).
* § 6 Abs 1 Z 1 bis 4 (öffentliche Verwaltung, Bodenreform, Liegenschaftsteilung): Eingaben, nicht als Ausnahme gerechnet.
* § 6 Abs 2 (Bestätigung der Behörde) und § 6 Abs 3 (Urkunden): nicht modelliert.
* § 7 Abs 2 und 3 (Inhalt des Antrags, Bewirtschaftungskonzept): nicht modelliert.
* § 8 Abs 1 Z 1 und Z 2 (Begriff Landwirt, ‚allgemeines Interesse‘, ‚wirtschaftlich gesunder Grundbesitz‘): Wertungen,
  deren Inhalt nicht aus dem Text folgt; die Beurteilung ist Eingabe.
* § 8 Abs 2 und Abs 3 (Beispiele für ordnungsgemäße Bewirtschaftung, zweijährige Tätigkeit): nicht modelliert.
* § 8 Abs 4 Z 1 bis 4 (Zusicherung, Dauer 10 Jahre, Erklärung des Pächters) als Eingabe `pachtZusicherung`.
* § 8a (Kundmachungsverfahren): nicht gelesen; Z 2 hängt davon ab und ist als Eingabe geführt.
-/
-- Modultabelle: §§ 5 bis 8 StGVG (Pacht, Familien- und Kleinflächenausnahme, Voraussetzungen) | `beispiel_pacht_grenzen`, `beispiel_gesamtausmass_grenze`, `abs4_offen_bei_offen`

namespace AustrianLawLean.StmkGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Art des Rechtsgeschäfts (§ 5 Abs 1): Eigentum (Z 1), Fruchtnießung (Z 2), Verpachtung (Z 4), sonstige Überlassung (Z 5). -/
inductive Art where
  /-- § 5 Abs 1 Z 1: die Übertragung des Eigentums. -/
  | eigentum
  /-- § 5 Abs 1 Z 2: die Einräumung des Fruchtnießungsrechtes. -/
  | fruchtnuss
  /-- § 5 Abs 1 Z 4: die Verpachtung. -/
  | verpachtung
  /-- § 5 Abs 1 Z 5: jede sonstige Überlassung zu einer Nutzung, die die land- und forstwirtschaftliche Nutzung beeinträchtigt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Verhältnis zwischen Veräußerer und Erwerber für die Familienausnahme (§ 6 Abs 1 Z 5). -/
inductive Verhaeltnis where
  /-- Ehegatten, Lebensgefährtinnen oder Lebensgefährten, eingetragene Partnerinnen oder Partner (lit a). -/
  | ehePartner
  /-- Verwandte in gerader Linie und die in lit b genannten Personen. -/
  | geradeLinie
  /-- Verwandte zweiten und dritten Grades in der Seitenlinie (lit c). -/
  | seitenlinie
  /-- Kein Verhältnis dieser Art. -/
  | keines
  deriving DecidableEq, Repr

/-- Das Rechtsgeschäft mit den Tatsachen, die §§ 5 und 6 verwenden. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Geschaeft where
  /-- Art des Rechtsgeschäfts (§ 5 Abs 1). -/
  art : Art
  /-- Ausmaß des Grundstücks in Quadratmetern, bei mehreren Pachtverträgen im räumlichen Zusammenhang einschließlich (§ 5 Abs 2). -/
  flaecheM2 : Nat
  /-- Dauer der Pacht in Monaten (§ 5 Abs 1 Z 4: mehr als 20 Jahre; Monate, damit die Grenze genau liegt). -/
  pachtdauerMonate : Nat
  /-- Land- oder forstwirtschaftliches Grundstück (Tatsache, § 2). -/
  landForstlich : Bool
  /-- Verhältnis zwischen den Vertragsparteien (§ 6 Abs 1 Z 5). -/
  verhaeltnis : Verhaeltnis
  /-- Flächen der letzten sieben Jahre, die unmittelbar angrenzend von derselben Käuferin oder demselben Käufer erworben wurden
      (§ 6 Abs 1 Z 7 zweiter Satz), in Quadratmetern. -/
  vorerwerbeM2 : Nat

/-- Genehmigungspflicht nach § 5 Abs 1 (Tatbestand, nur aus Tatsachen). Bei der Verpachtung (Z 4) braucht es mehr als
    2 ha (20 000 m²) und mehr als 20 Jahre (240 Monate). -/
def genehmigungspflichtTatbestand (g : Geschaeft) : Bool :=
  g.landForstlich && match g.art with
    | .eigentum => true
    | .fruchtnuss => true
    | .verpachtung => decide (g.flaecheM2 > 20000) && decide (g.pachtdauerMonate > 240)
    | .sonstige => true

/-- Die Familienausnahme nach § 6 Abs 1 Z 5: nur bei einer Übertragung des Eigentums zwischen den genannten Personen. -/
def familienausnahme (g : Geschaeft) : Bool :=
  (g.art == .eigentum) && (g.verhaeltnis != .keines)

/-- Die Kleinflächenausnahme nach § 6 Abs 1 Z 7: das Gesamtausmaß (Grundstück und angrenzende Vorerwerbe) bis
    einschließlich 3 000 m². -/
def kleinflaechenausnahme (g : Geschaeft) : Bool :=
  decide (g.flaecheM2 + g.vorerwerbeM2 ≤ 3000)

/-- Genehmigungspflicht nach § 5 abzüglich der Ausnahmen des § 6 Abs 1 Z 5 und Z 7 (nur Tatsachen). -/
def genehmigungspflicht (g : Geschaeft) : Bool :=
  genehmigungspflichtTatbestand g && !familienausnahme g && !kleinflaechenausnahme g

/-- Wesentliche Bedeutung für den Betrieb des Pächters (§ 8 Abs 5): mindestens 2 ha und mehr als ein Drittel der
    landwirtschaftlichen Flächen des Betriebs (ohne Almflächen). `3 * g > b` heißt „mehr als ein Drittel“. -/
def wesentlich (grundstueckM2 betriebM2 : Nat) : Bool :=
  decide (grundstueckM2 ≥ 20000) && decide (3 * grundstueckM2 > betriebM2)

/-- Die Wertungen der Genehmigung nach § 8 Abs 1 und Abs 4. Jede Wertung steht für ein Merkmal; Voreinstellung nur `offen`. -/
structure Pruefung where
  /-- § 8 Abs 1 Z 1: die Erwerberin oder der Erwerber ist Landwirtin oder Landwirt (Begriff nicht modelliert). -/
  landwirt : Wertung := offen
  /-- § 8 Abs 1 Z 1: ordnungsgemäße Bewirtschaftung ist glaubhaft gemacht. -/
  ordnungsgemaess : Wertung := offen
  /-- § 8 Abs 1 Z 1 und Z 2: das Rechtsgeschäft widerspricht dem allgemeinen Interesse am Bauernstand bzw. am gesunden Grundbesitz nicht. -/
  keinWiderspruch : Wertung := offen
  /-- § 8 Abs 1 Z 1 zweiter Halbsatz: ein geeigneter Landwirt tritt im Kundmachungsverfahren auf (§ 8a Abs 3, nicht gelesen). -/
  geeigneterLandwirtAufgetreten : Wertung := offen
  /-- § 8 Abs 1 Z 2: im Kundmachungsverfahren meldet sich keine Landwirtin und kein Landwirt (§ 8a, nicht gelesen). -/
  keinLandwirtMeldet : Wertung := offen
  /-- § 8 Abs 4: die Grundstücke wurden in den letzten 10 Jahren in Pacht bewirtschaftet, und die Erwerberin oder der Erwerber
      sichert die Bewirtschaftung für mindestens 10 Jahre schriftlich zu (zusammengefasst als Eingabe). -/
  pachtZusicherung : Wertung := offen

/-- Voraussetzungen nach § 8 Abs 1 Z 1: Landwirt, ordnungsgemäß bewirtschaftet und nicht widersprechend; der Widerspruch
    ist nach dem zweiten Halbsatz „jedenfalls“ anzunehmen, wenn die Erwerberin keine Landwirtin ist und ein geeigneter
    Landwirt auftritt. -/
def abs1Z1 (p : Pruefung) : Wertung :=
  und (und p.landwirt p.ordnungsgemaess)
    (nicht (oder (und (nicht p.landwirt) p.geeigneterLandwirtAufgetreten) (nicht p.keinWiderspruch)))

/-- Voraussetzungen nach § 8 Abs 1 Z 2: keine Landwirtin und kein Landwirt meldet sich, kein Widerspruch, ordnungsgemäß. -/
def abs1Z2 (p : Pruefung) : Wertung :=
  und (und p.keinLandwirtMeldet p.keinWiderspruch) p.ordnungsgemaess

/-- § 8 Abs 1: die Genehmigung ist zu erteilen, wenn Z 1 oder Z 2 vorliegt (Lesart: Alternative). -/
def abs1 (p : Pruefung) : Wertung :=
  oder (abs1Z1 p) (abs1Z2 p)

/-- § 8 Abs 4: „Liegen die Voraussetzungen des Abs. 1 … nicht vor“, ist dennoch zu genehmigen, wenn die Pachtzusicherung
    gegeben ist. Die Ausnahme greift nur bei `nein` des Abs 1 (nicht bei `offen`). -/
def abs4 (p : Pruefung) : Wertung :=
  und (nicht (abs1 p)) p.pachtZusicherung

/-- Die Genehmigung nach § 8 insgesamt (Abs 1 oder die Ausnahme des Abs 4). -/
def genehmigung (p : Pruefung) : Wertung :=
  oder (abs1 p) (abs4 p)

/-! ## Sätze -/

/-- Die Pachtpflicht verlangt beides: mehr als 2 ha und mehr als 20 Jahre. -/
theorem verpachtung_braucht_beides (g : Geschaeft) (h : g.art = .verpachtung) (hf : g.flaecheM2 ≤ 20000) :
    genehmigungspflichtTatbestand g = false := by
  simp only [genehmigungspflichtTatbestand, h]
  have : decide (g.flaecheM2 > 20000) = false := by simp; omega
  simp [this]

/-- Eine Übertragung zwischen Ehegatten ist nie Verpachtung und kann nur über die Familienausnahme frei sein. -/
theorem familienausnahme_nur_eigentum (g : Geschaeft) (h : g.art ≠ .eigentum) : familienausnahme g = false := by
  simp [familienausnahme, h]

/-- Die Ausnahmen nach § 6 schließen die Genehmigungspflicht aus. -/
theorem ausnahme_schliesst_pflicht_aus (g : Geschaeft) (h : familienausnahme g = true) :
    genehmigungspflicht g = false := by
  simp [genehmigungspflicht, h]

/-- Die Pachtausnahme nach § 8 Abs 4 greift nur, wenn Abs 1 nicht vorliegt: bei offenem Abs 1 bleibt sie offen. -/
theorem abs4_offen_bei_offen (p : Pruefung) (h : abs1 p = offen) (hz : p.pachtZusicherung = ja) :
    abs4 p = offen := by
  simp only [abs4, h, hz, nicht, und]

/-- Die Frist des § 7 Abs 1 („binnen einem Monat ab Vertragsabschluss“): der Tag im Folgemonat (Lesart, Zählweise als Annahme),
    mit dem Fristende nach § 33 Abs 2 AVG als offener Bereich (`Grundlagen.Fristende`). -/
def antragsfrist (vertrag eingang : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vertrag 1) eingang

/-- Vertrag am 10. März 2027: der rechnerische Tag 10. April 2027 ist ein Samstag, Antrag am Freitag, 9. April, ist rechtzeitig. -/
theorem beispiel_antrag_freitag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 9 } = ja := by decide

/-- Derselbe Vertrag, Antrag am Sonntag, 11. April 2027: zwischen rechnerischem Tag und Verschiebung offen. -/
theorem beispiel_antrag_sonntag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 11 } = offen := by decide

/-- Antrag am 13. April 2027: nach dem verschobenen Ende nicht mehr rechtzeitig. -/
theorem beispiel_antrag_zu_spaet :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 13 } = nein := by decide

/-- Ist Abs 1 erfüllt, genügt das für die Genehmigung. -/
theorem abs1_genuegt (p : Pruefung) (h : abs1 p = ja) : genehmigung p = ja := by
  simp only [genehmigung, h, oder]

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Ein Grundstück ohne Ausnahme: Eigentumsübertragung zwischen Fremden, 6 000 m², Vorerwerb 0. -/
def beispielKauf : Geschaeft :=
  { art := .eigentum, flaecheM2 := 6000, pachtdauerMonate := 0, landForstlich := true, verhaeltnis := .keines,
    vorerwerbeM2 := 0 }

/-- Übertragung an ein Kind (gerade Linie): Familienausnahme, keine Genehmigungspflicht. -/
def beispielKind : Geschaeft := { beispielKauf with verhaeltnis := .geradeLinie }

/-- Verpachtung unter Verwandten: Familienausnahme gilt nicht, die Pacht bleibt genehmigungspflichtig. -/
def beispielVerpachtungVerwandt : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 30000, pachtdauerMonate := 241, verhaeltnis := .geradeLinie }

/-- Gesamtausmaß genau 3 000 m² (Grundstück 2 000 m², Vorerwerb 1 000 m²): Kleinflächenausnahme. -/
def beispielKlein : Geschaeft := { beispielKauf with flaecheM2 := 2000, vorerwerbeM2 := 1000 }

/-- Gesamtausmaß 3 001 m²: keine Kleinflächenausnahme. -/
def beispielKlein1 : Geschaeft := { beispielKauf with flaecheM2 := 2000, vorerwerbeM2 := 1001 }

/-- Eine Vorlage mit allen Wertungen `nein`, außer der Landwirtin oder dem Landwirt (ja). -/
def muster : Pruefung :=
  { landwirt := ja, ordnungsgemaess := ja, keinWiderspruch := ja, geeigneterLandwirtAufgetreten := nein,
    keinLandwirtMeldet := nein, pachtZusicherung := nein }

/-- Beispiel für die Pachtverhältnisse: 20 000 m² genau und 240 Monate genau: keine Pflicht. -/
def beispielPachtGrenze : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 20000, pachtdauerMonate := 240 }

theorem beispiel_pacht_grenzen :
    genehmigungspflichtTatbestand beispielPachtGrenze = false ∧
    genehmigungspflichtTatbestand { beispielPachtGrenze with flaecheM2 := 20001 } = false ∧
    genehmigungspflichtTatbestand { beispielPachtGrenze with pachtdauerMonate := 241, flaecheM2 := 20001 } = true := by
  decide

theorem beispiel_verpachtung_familie :
    genehmigungspflicht beispielVerpachtungVerwandt = true := by decide

theorem beispiel_gesamtausmass_grenze :
    kleinflaechenausnahme beispielKlein = true ∧ kleinflaechenausnahme beispielKlein1 = false := by decide

theorem beispiel_kind_frei : genehmigungspflicht beispielKind = false := by decide

theorem beispiel_wesentlich_drittel :
    wesentlich 20000 60000 = false ∧ wesentlich 20001 60000 = true := by decide

/-- Eine Erwerberin, die Landwirtin ist und alle Voraussetzungen erfüllt: Genehmigung erteilt. -/
theorem beispiel_abs1_erteilt : genehmigung muster = ja := by decide

/-- Dieselbe Vorlage, aber die Landwirtin ist offen: die Genehmigung bleibt offen. -/
theorem beispiel_landwirt_offen : genehmigung { muster with landwirt := offen } = offen := by decide

/-- Ohne Landwirtin, aber mit einem geeigneten Landwirt im Verfahren: Widerspruch, Abs 1 Z 1 scheitert. -/
theorem beispiel_geeigneter_landwirt : abs1Z1 { muster with landwirt := nein, geeigneterLandwirtAufgetreten := ja } = nein := by
  decide

/-- Eine Vorlage ohne Landwirtin mit Pachtzusicherung: der Fall des § 8 Abs 4. -/
def pachtVorlage : Pruefung := { muster with landwirt := nein, pachtZusicherung := ja }

/-- Pachtausnahme: ohne Landwirtin, aber mit Zusicherung, greift § 8 Abs 4. -/
theorem beispiel_pachtausnahme : genehmigung pachtVorlage = ja := by decide

end AustrianLawLean.StmkGVG.Genehmigung
