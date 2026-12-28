import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Straßengesetz 2005: wer die Straße bezahlt und räumt (§§ 7 und 10 bis 14)

Fassung: RIS, Landesrecht Burgenland, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000352.
Geltende Dokumente: § 7 `LBG40028077` (seit 23. 5. 2025), § 10 `LBG40005847`, § 11 `LBG40005848`, § 13 `LBG40005850`, § 14 `LBG40005851`
(alle seit 1. 10. 2005), § 12 `LBG40028078` (seit 23. 5. 2025), § 42 `LBG40028082`.
Zitate (RIS, Landesrecht Burgenland, Gesetzesnummer 20000352):
* **§ 7 Abs 5:** „Der Winterdienst (Aufstellen von Schneezeichen und Schneezäunen, Schneeräumung und Streuung) auf den öffentlichen Straßen obliegt dem jeweiligen Straßenerhalter.“
* **§ 7 Abs 6:** „Auf Verkehrsflächen von untergeordneter Bedeutung, an denen keine bewohnten Gebäude liegen, kann der Winterdienst entfallen. Auf den Entfall ist jedoch in geeigneter Weise aufmerksam zu machen.“
* **§ 10:** „Die Kosten des Baues und der Erhaltung der Straßen sind vom jeweiligen Straßenerhalter zu tragen, sofern sich nicht aus den folgenden Bestimmungen etwas anderes ergibt oder von Dritten auf Grund eines besonderen Rechtstitels Verpflichtungen des Straßenerhalters übernommen werden.“
* **§ 11 Abs 2:** „Werden neben den Landesstraßen im Freiland Begleitwege, Gehsteige, Gehwege oder Radwege auf Wunsch der Gemeinde errichtet, sind die Kosten der Asphaltierung von den Gemeinden zu tragen.“
* **§ 12 Abs 2 (Schluss):** „Für die unter lit. c) bis e) genannten Bestandteile haben die Gemeinden die Kosten aber nur zu tragen, wenn diese Bestandteile im Einvernehmen mit der Gemeinde errichtet wurden.“
* **§ 12 Abs 5:** „Das Land (die Landesstraßenverwaltung) kann für den Bau von Über- und Unterführungen für Fußgänger und Radfahrer nach Maßgabe der für den Durchzugsverkehr erzielbaren Vorteile oder allfällig ersparter sonstiger Aufwendungen einen Beitrag bis höchstens 50 von Hundert der Baukosten einer einfachen Bauausführung leisten.“
* **§ 13 Abs 2:** „Die Straßenbaulast für den Bau und die Erhaltung von Gemeindestraßen, die die Grenze zwischen zwei Gemeinden bilden, sowie von Brücken über solche Gewässer, obliegt beiden Gemeinden zu gleichen Teilen.“ „Bei einem auffallenden Missverhältnis der Benützung dieser Grenzstraßen bzw. Grenzbrücken hat die Landesregierung die Kosten nach Maßgabe der Benützung und des Verkehrsaufkommens bescheidmäßig aufzuteilen.“
* **§ 12 Abs 2 lit a:** „für alle baulichen Maßnahmen, die über die in Abs. 1 angeführten Maßnahmen hinausgehen“
* **§ 12 Abs 5 Satz 2:** „Soweit bestehende Anlagen durch Baumaßnahmen an Landesstraßen erweitert oder wiederhergestellt werden müssen, obliegt die Kostentragung für die Baumaßnahmen zur Gänze dem Land (der Landesstraßenverwaltung).“
* **§ 14 Abs 1 (Schluss):** „so hat das Unternehmen oder der Verkehrsinteressent dem Straßenerhalter die Mehrkosten zu vergüten.“
* **§ 42 Abs 2:** „Die Kostenbeitragsverpflichtung gemäß § 12 Abs. 2 lit. b gilt nur für nach dem Inkrafttreten dieses Gesetzes fertiggestellte Straßenbestandteile (Gehsteige, Gehwege, Parkplätze etc).“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 12 wird in der Fassung ab 23. 5. 2025 modelliert (LGBl. Nr. 34/2025 änderte Abs 2 und ließ Abs 3 entfallen): `ortsgebietBaukosten` und `ortsgebietErhaltung`
sagen für frühere Tage `none`. Die §§ 7, 10, 11, 13 und 14 gelten in der modellierten Fassung seit 1. 10. 2005 (§ 7 siehe unten).
§ 7 gilt in dieser Fassung seit 23. 5. 2025; die Vorfassung (`LBG40007623`, gelesen zum 1. 1. 2025) hat in Abs 5 und 6
denselben Wortlaut.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 12 Abs 2 lit b und § 42 Abs 2:** Der Oberbau der Anlagen des Abs 1 lit f fällt der Gemeinde nur für nach dem 1. 10. 2005 fertiggestellte
  Bestandteile zu. Gelesen wird ‚nach dem Inkrafttreten‘ als ab dem 2. 10. 2005; der 1. 10. 2005 selbst bleibt `none`. Für ältere Bestandteile
  trifft die Gemeinde die Pflicht nicht, es zahlt das Land (§ 11 Abs 1).
* **§ 11 Abs 1:** Wo § 12 Abs 2 die Gemeinde nicht verpflichtet (ohne Einvernehmen, alter Oberbau) und § 11 Abs 2 nicht greift, bleibt es bei den
  Landesmitteln.
* **§ 12 Abs 2 letzter Satz:** Die Einschränkung nennt lit c bis e, nicht lit a, b und f.
* **§ 12 Abs 2 lit a und f:** Die von lit f ausgenommene Beleuchtung von Schutzwegen und Verkehrsanlagen nennt Abs 1 nicht. Sie kann unter den
  Auffangtatbestand der lit a fallen, oder die Ausnahme in lit f will sie der Gemeinde gerade abnehmen. Beides ist vertretbar; das Modell sagt `none`.
* **§ 12 Abs 5 Satz 2:** Für Fahrbahn, Unterbau und Über- und Unterführungen gilt bei der durch Baumaßnahmen an der Landesstraße nötigen Erweiterung
  oder Wiederherstellung: Das Land zahlt. Ob ‚bestehende Anlagen‘ auch die übrigen Anlagen des Abs 2 meint, obwohl der Satz im Absatz über die
  Unterführungen steht, bleibt `none`.
* **§ 42 Abs 2 und Parkplätze:** Der Satz verweist auf § 12 Abs 2 lit b, seine Klammer nennt aber auch Parkplätze, die heute in lit d stehen. Für vor
  dem 2. 10. 2005 fertiggestellte Parkplätze sagt das Modell `none`.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚Bgld StraßenG 2005‘ §§ 7, 10, 18, 26 (VwGH) sowie §§ 12, 14, 19, 35, 37, 41 (VwGH, auch ‚StraßenG Bgld 2005‘ §§ 12, 14, 37): 0 Treffer; Wortsuche ‚Straßengesetz Burgenland Sondernutzung‘ (VwGH, Justiz): 0. Die übrigen Paragraphen dieses Moduls wurden nicht einzeln abgefragt. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000352/p12/abs4: Vereinbarung eines Kostenersatzes mit Anliegern (‚können‘), ohne Maß außer der Angemessenheit
* Welche Anlage im Einzelfall unter welche Litera fällt (etwa ‚in der verkehrstechnisch notwendigen Breite‘): Der Aufrufer nennt den Anlagenteil.
* § 11 Abs 3, § 12 Abs 6 Satz 2, § 15 (Entscheidung im Streit), §§ 16 und 17.
* @nicht-modelliert 20000352/p7/abs1: Planung, Bau und Erhaltung nach dem Stand der Technik, Programmsatz
* @nicht-modelliert 20000352/p7/abs2: Abwägung bei Bauvorhaben
* @nicht-modelliert 20000352/p7/abs2a: Umweltprüfung der Straßenplanung, Verfahren mit Verweis auf das Raumplanungsgesetz
* @nicht-modelliert 20000352/p7/abs3: geeignete Bauprodukte, Verweis auf Zulassungsrecht
* @nicht-modelliert 20000352/p7/abs4: Überprüfungspflicht für Brücken und Stützmauern, ohne Maß für ‚regelmäßig‘
* @nicht-modelliert 20000352/p7/abs5: der Winterdienst obliegt dem Straßenerhalter; Zuständigkeit ohne Eingaben, im Kopf zitiert
* @nicht-modelliert 20000352/p7/abs7: Vereinbarungen des Straßenerhalters mit anderen Rechtsträgern (‚kann‘)
* @nicht-modelliert 20000352/p11/abs3: Beleuchtung von Fahrbahnteilern auf Gemeindewunsch: Gemeinde zahlt, nicht gerechnet
* @nicht-modelliert 20000352/p12/abs3: entfallen mit LGBl. Nr. 34/2025
* @nicht-modelliert 20000352/p13/abs1: Baulast der Gemeinden für Gemeindestraßen, Grundregel ohne Eingaben
* @nicht-modelliert 20000352/p14/abs2: anteilige Aufteilung der Mehrkosten auf mehrere, ohne Schlüssel
* @nicht-modelliert 20000352/p42/abs1: alte Bescheide und Zustimmungen bleiben unberührt, anhängige Verfahren laufen nach diesem Gesetz; die Funktionen prüfen keine alten Akte
* @nicht-modelliert 20000352/p42/abs3: bestehende Eisenbahnzufahrtsstraßen: ein Drittel der Bahn, offen für ein weiteres Paket
* @nicht-modelliert 20000352/p42/abs4: Auflassung dieser Straßen durch Verordnung
* @nicht-modelliert 20000352/p42/abs5: Fortgeltung alter Widmungen und Güterwege
* @nicht-modelliert 20000352/p42/abs6: Übergang für Verfahren zu den übertragenen Bundesstraßen
* @nicht-modelliert 20000352/p42/abs7: Fortgeltung alter Trassenverordnungen
* @nicht-modelliert 20000352/p42/abs8: Notifikationshinweis
* @nicht-modelliert 20000352/p42/abs9: Übergang zur Umweltprüfung
* @nicht-modelliert 20000352/p42/abs10: Übergang zu Entschädigungen für die Mitbenützung von Kanälen (früherer § 12 Abs 3)
* @nicht-modelliert 20000352/p12/abs6/satz2: Übertragung weitergehender Erhaltung auf Gemeinden durch Vereinbarung (‚kann‘).
-/

-- Modultabelle: §§ 7, 10 bis 14, 42 Abs 2 Bgld. Straßengesetz 2005 (Baulast, Ortsgebiet, Winterdienst, Mehrkosten) | `winterdienstEntfallMoeglich_gdw`, `gehsteig_geteilt`, `grenzstrasse_haelften`

namespace AustrianLawLean.BgldStrG.Baulast

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt § 12 in der modellierten Fassung. -/
def geltungP12 : Datum := ⟨2025, 5, 23⟩

/-- Wer die Kosten trägt. -/
inductive Traeger where
  /-- Das Land (Landesstraßenverwaltung). -/
  | land
  /-- Die Gemeinde. -/
  | gemeinde
  /-- Der jeweilige Straßenerhalter (§ 10). -/
  | strassenerhalter
  /-- Die modellierte Bestimmung sagt für diesen Fall nicht, wer zahlt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-! ## § 12: Landesstraßen in Ortsgebieten -/

/-- Die Anlagenteile des § 12 Abs 1 und 2 (Bau). -/
inductive Anlage where
  /-- Abs 1 lit a bis e, g: Fahrstreifen der Hauptfahrbahn, Randstein, Fahrbahnteiler, Grünstreifen, Busbucht, Wasserableitung. -/
  | fahrbahn
  /-- Abs 1 lit f: Unterbau und Oberbau bis zum Planum der ungebundenen Tragschicht von Gehsteigen, Radwegen usw. -/
  | unterbauNebenanlage
  /-- Abs 2 lit b: Oberbau ab dem Planum dieser Anlagen; `fertig` ist der Tag der Fertigstellung. -/
  | oberbauNebenanlage (fertig : Datum)
  /-- Abs 2 lit c: Nebenfahrbahn. -/
  | nebenfahrbahn (einvernehmen : Bool)
  /-- Abs 2 lit d: Parkplatz; `fertig` ist der Tag der Fertigstellung (§ 42 Abs 2). -/
  | parkplatz (einvernehmen : Bool) (fertig : Datum)
  /-- Abs 2 lit e: Über- oder Unterführung für Fußgänger und Radfahrer. -/
  | unterfuehrung (einvernehmen : Bool)
  /-- Abs 2 lit f: Straßenbeleuchtung; `verkehrsanlage` für die Beleuchtung von Schutzwegen und anderen Einrichtungen zur Regelung und
      Sicherung des Verkehrs, die lit f ausnimmt. -/
  | beleuchtung (verkehrsanlage : Bool)
  /-- Abs 2 lit a: jede bauliche Maßnahme, die über die des Abs 1 hinausgeht und in lit b bis f nicht genannt ist. -/
  | sonstigeMassnahme
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1, 2 und 5 Satz 2**: Wer die Baukosten eines Anlagenteils einer Landesstraße im Ortsgebiet trägt, am Tag `stichtag`.
    `durchLandMassnahme`: Eine bestehende Anlage muss wegen Baumaßnahmen an der Landesstraße erweitert oder wiederhergestellt werden. Ohne
    Einvernehmen (lit c bis e) und für vor dem 1. 10. 2005 fertiggestellten Oberbau trägt die Gemeinde nicht; dann bleibt es bei den
    Landesmitteln (§ 11 Abs 1). `none`: vor dem 23. 5. 2025 und bei offenen Lesarten.
    @key 20000352/p11/abs1
    @key 20000352/p12/abs1
    @key 20000352/p12/abs2
    @key 20000352/p12/abs5/satz2
    @key 20000352/p42/abs2 -/
def ortsgebietBaukosten (stichtag : Datum) (a : Anlage) (durchLandMassnahme : Bool) : Option Traeger :=
  if stichtag.lt geltungP12 then none
  else match a with
    | .fahrbahn => some .land
    | .unterbauNebenanlage => some .land
    | .unterfuehrung e => some (if durchLandMassnahme then .land else if e then .gemeinde else .land)
    | a =>
      if durchLandMassnahme then none
      else match a with
        | .oberbauNebenanlage fertig =>
            if Datum.lt ⟨2005, 10, 1⟩ fertig then some .gemeinde
            else if fertig = ⟨2005, 10, 1⟩ then none else some .land
        | .parkplatz e fertig =>
            if !e then some .land else if Datum.lt ⟨2005, 10, 1⟩ fertig then some .gemeinde else none
        | .nebenfahrbahn e => some (if e then .gemeinde else .land)
        | .beleuchtung v => if v then none else some .gemeinde
        | _ => some .gemeinde

/-- **§ 12 Abs 2 letzter Satz: Ohne Einvernehmen mit der Gemeinde zahlt sie den Parkplatz nicht.** -/
theorem ohne_einvernehmen_nicht_gemeinde (d f : Datum) (m : Bool) :
    ortsgebietBaukosten d (.parkplatz false f) m ≠ some .gemeinde := by
  unfold ortsgebietBaukosten
  split
  · simp
  · cases m <;> simp

/-- **§ 12 Abs 1 lit f und Abs 2 lit b: Beim selben neuen Gehsteig zahlt das Land den Unterbau, die Gemeinde den Oberbau** (ab der modellierten
    Fassung, bei Fertigstellung nach dem 1. 10. 2005, nicht bei Wiederherstellung). -/
theorem gehsteig_geteilt (d f : Datum) (hd : d.lt geltungP12 = false) (hf : Datum.lt ⟨2005, 10, 1⟩ f = true) :
    ortsgebietBaukosten d .unterbauNebenanlage false = some .land
      ∧ ortsgebietBaukosten d (.oberbauNebenanlage f) false = some .gemeinde := by
  simp [ortsgebietBaukosten, hd, hf]

example : ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2005, 10, 2⟩) false = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2005, 10, 1⟩) false = none
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2005, 9, 30⟩) false = some .land
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2010, 6, 1⟩) true = none
    ∧ ortsgebietBaukosten ⟨2025, 5, 22⟩ .fahrbahn false = none ∧ ortsgebietBaukosten ⟨2025, 5, 23⟩ .fahrbahn false = some .land
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.nebenfahrbahn true) false = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.parkplatz true ⟨2005, 10, 2⟩) false = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.parkplatz true ⟨2005, 10, 1⟩) false = none
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.unterfuehrung false) false = some .land
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.unterfuehrung false) true = some .land
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.beleuchtung false) false = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.beleuchtung true) false = none
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ .sonstigeMassnahme false = some .gemeinde := by decide
example : ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2010, 6, 1⟩) false = some .gemeinde :=
  (gehsteig_geteilt ⟨2026, 3, 1⟩ ⟨2010, 6, 1⟩ (by decide) (by decide)).2
example : ortsgebietBaukosten ⟨2026, 3, 1⟩ (.parkplatz false ⟨2020, 1, 1⟩) false ≠ some .gemeinde :=
  ohne_einvernehmen_nicht_gemeinde _ _ _

/-- Die Anlagenteile, deren Erhaltung § 12 Abs 6 Satz 1 nennt. -/
inductive Erhaltungsteil where
  /-- Gehsteig, Gehweg, Hauszufahrtsbereich, Fahrgastaufstellfläche, Fußgängeraufstandsfläche bei Fahrbahnteilern, Radweg, Geh- und Radweg,
      Parkplatz, Grünfläche, Bepflanzung oder Straßenbeleuchtung. -/
  | nebenanlage
  /-- Fahrbahn der Landesstraße. -/
  | fahrbahn
  /-- Abfuhr des vom Land von der Fahrbahn entfernten Schnees (Abs 7). -/
  | schneeabfuhr
  deriving DecidableEq, Repr

/-- **§ 12 Abs 6 und 7**: Erhaltung und Schneeabfuhr im Ortsgebiet. Die Fahrbahn bleibt beim Land (§ 11 Abs 1); die Übertragung nach Abs 6
    Satz 2 ist nicht modelliert. `none` vor dem 23. 5. 2025.
    @key 20000352/p12/abs6/satz1
    @key 20000352/p12/abs7 -/
def ortsgebietErhaltung (stichtag : Datum) (t : Erhaltungsteil) : Option Traeger :=
  if stichtag.lt geltungP12 then none
  else some (match t with
    | .nebenanlage | .schneeabfuhr => .gemeinde
    | .fahrbahn => .land)

example : ortsgebietErhaltung ⟨2026, 1, 1⟩ .nebenanlage = some .gemeinde
    ∧ ortsgebietErhaltung ⟨2026, 1, 1⟩ .fahrbahn = some .land
    ∧ ortsgebietErhaltung ⟨2026, 1, 1⟩ .schneeabfuhr = some .gemeinde
    ∧ ortsgebietErhaltung ⟨2025, 5, 22⟩ .nebenanlage = none := by decide

/-- **§ 12 Abs 5 Satz 1**: der höchste freiwillige Beitrag des Landes zum Bau einer Über- oder Unterführung für Fußgänger und Radfahrer in Cent:
    50 von Hundert der Baukosten einer einfachen Bauausführung, abgerundet (‚höchstens‘). Die Wiederherstellung durch Baumaßnahmen des Landes ist
    kein Beitrag: dann zahlt das Land die Baumaßnahmen (`ortsgebietBaukosten`).
    @key 20000352/p12/abs5/satz1 -/
def landesbeitragHoechstensCent (einfacheBaukostenCent : Nat) : Nat := einfacheBaukostenCent / 2

/-- **Das Land gibt als Beitrag nie mehr als die Hälfte der einfachen Baukosten.** -/
theorem beitrag_hoechstens_haelfte_bgld (k : Nat) : 2 * landesbeitragHoechstensCent k ≤ k := by
  simp only [landesbeitragHoechstensCent]; omega

example : landesbeitragHoechstensCent 10000001 = 5000000 := by decide
example : 2 * landesbeitragHoechstensCent 9 ≤ 9 := beitrag_hoechstens_haelfte_bgld 9

/-! ## §§ 10, 11 Abs 2, 13 Abs 2 und 14 -/

/-- **§ 10 Satz 1**: die allgemeine Baulast. Ein Dritter mit besonderem Rechtstitel oder eine Sonderbestimmung geht vor.
    @key 20000352/p10 -/
def allgemeineBaulast (sonderbestimmung dritterMitTitel : Bool) : Traeger :=
  if sonderbestimmung || dritterMitTitel then .nichtGeregelt else .strassenerhalter

/-- **§ 11 Abs 2**: Asphaltierung von Begleitwegen, Gehsteigen, Gehwegen und Radwegen neben Landesstraßen im Freiland: Die Gemeinde zahlt,
    wenn sie auf ihren Wunsch errichtet werden; sonst bleibt es bei den Landesmitteln (§ 11 Abs 1).
    @key 20000352/p11/abs1
    @key 20000352/p11/abs2 -/
def asphaltierungFreiland (wunschDerGemeinde : Bool) : Traeger :=
  if wunschDerGemeinde then .gemeinde else .land

/-- **§ 13 Abs 2**: Anteile der beiden Gemeinden an einer Grenzstraße in Cent, `(erste, zweite)`; der Cent bei ungeradem Betrag wird der ersten
    zugeschlagen (Lesart: die Teilung in ganze Cent regelt das Gesetz nicht). Bei auffallendem Missverhältnis der Benützung teilt die
    Landesregierung mit Bescheid auf; dann, und solange das offen ist, `none`.
    @key 20000352/p13/abs2 -/
def grenzstrasseAnteileCent (missverhaeltnis : Wertung) (kostenCent : Nat) : Option (Nat × Nat) :=
  match missverhaeltnis with
  | .nein => some (kostenCent - kostenCent / 2, kostenCent / 2)
  | .ja | .offen => none

/-- **Ohne auffallendes Missverhältnis ergeben die Anteile die Kosten und unterscheiden sich um höchstens einen Cent.** -/
theorem grenzstrasse_haelften (k : Nat) (p : Nat × Nat) (h : grenzstrasseAnteileCent nein k = some p) :
    p.1 + p.2 = k ∧ p.1 - p.2 ≤ 1 := by
  simp only [grenzstrasseAnteileCent, Option.some.injEq] at h
  subst h
  simp only []; omega

/-- **§ 14 Abs 1**: Muss die Straße wegen besonderer Art oder Häufigkeit der Benützung durch ein Unternehmen oder einen Verkehrsinteressenten
    (samt Kundschaften und Zulieferern) aufwändiger gebaut oder erhalten werden, als der allgemeine Verkehr verlangt, so sind die Mehrkosten zu
    vergüten. `aufwaendiger` und `durchSie` sind Tatsachen der Lage. `none` auch bei unmöglichen Zahlen (aufwändiger, aber nicht teurer). Die
    Aufteilung auf mehrere nach Abs 2 rechnet das Modell nicht.
    @key 20000352/p14/abs1 -/
def mehrkostenZuVerguetenCent (stichtag : Datum) (durchSie aufwaendiger : Wertung) (aufwaendigCent ueblichCent : Nat) : Option Nat :=
  if stichtag.lt ⟨2005, 10, 1⟩ then none else match Wertung.und durchSie aufwaendiger with
  | .ja => if aufwaendigCent ≤ ueblichCent then none else some (aufwaendigCent - ueblichCent)
  | .nein => some 0
  | .offen => none

example : mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ ja ja 500000 300000 = some 200000
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ nein offen 500000 300000 = some 0
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ ja nein 500000 300000 = some 0
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ offen ja 500000 300000 = none
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ ja ja 300000 500000 = none
    ∧ allgemeineBaulast false false = .strassenerhalter ∧ allgemeineBaulast true false = .nichtGeregelt
    ∧ allgemeineBaulast false true = .nichtGeregelt
    ∧ asphaltierungFreiland true = .gemeinde ∧ asphaltierungFreiland false = .land
    ∧ grenzstrasseAnteileCent nein 101 = some (51, 50) ∧ grenzstrasseAnteileCent ja 101 = none
    ∧ grenzstrasseAnteileCent offen 101 = none := by decide
example : 51 + 50 = 101 := (grenzstrasse_haelften 101 (51, 50) (by decide)).1

/-! ## § 7 Abs 5 und 6: Winterdienst -/

/-- **§ 7 Abs 6**: Darf der Winterdienst entfallen? Nur auf Verkehrsflächen untergeordneter Bedeutung ohne bewohnte Gebäude. Der Entfall ist
    ein ‚kann‘; `ja` heißt: er ist zulässig. Der Hinweis nach Satz 2 ist eine Pflicht beim Entfall, keine Voraussetzung.
    @key 20000352/p7/abs6 -/
def winterdienstEntfallMoeglich (untergeordnet : Wertung) (bewohnteGebaeude : Bool) : Wertung :=
  Wertung.und untergeordnet (Wertung.ofBool (!bewohnteGebaeude))

/-- **Der Entfall ist genau dann sicher zulässig, wenn die Fläche untergeordnet ist und kein bewohntes Gebäude daran liegt.** -/
theorem winterdienstEntfallMoeglich_gdw (u : Wertung) (b : Bool) :
    winterdienstEntfallMoeglich u b = ja ↔ u = ja ∧ b = false := by
  cases u <;> cases b <;> decide

example : winterdienstEntfallMoeglich ja false = ja ∧ winterdienstEntfallMoeglich ja true = nein
    ∧ winterdienstEntfallMoeglich offen false = offen ∧ winterdienstEntfallMoeglich offen true = nein := by decide
example : winterdienstEntfallMoeglich ja true ≠ ja := fun h => by
  have := (winterdienstEntfallMoeglich_gdw _ _).1 h; simp at this

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2005, 10, 1⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_bgld_baulast {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 10 Satz 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def allgemeineBaulastAm (stichtag : Datum) (sonderbestimmung dritterMitTitel : Bool) : Option (Traeger) := amStichtag stichtag (allgemeineBaulast sonderbestimmung dritterMitTitel)

/-- **§ 11 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def asphaltierungFreilandAm (stichtag : Datum) (wunschDerGemeinde : Bool) : Option (Traeger) := amStichtag stichtag (asphaltierungFreiland wunschDerGemeinde)

/-- **§ 13 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def grenzstrasseAnteileAm (stichtag : Datum) (missverhaeltnis : Wertung) (kostenCent : Nat) : Option (Nat × Nat) :=
  (amStichtag stichtag (grenzstrasseAnteileCent missverhaeltnis kostenCent)).join

/-- **§ 7 Abs 6**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def winterdienstEntfallAm (stichtag : Datum) (untergeordnet : Wertung) (bewohnteGebaeude : Bool) : Option (Wertung) := amStichtag stichtag (winterdienstEntfallMoeglich untergeordnet bewohnteGebaeude)

example : winterdienstEntfallAm ⟨2005, 9, 30⟩ .ja false = none ∧ winterdienstEntfallAm ⟨2005, 10, 1⟩ .ja false = some (Wertung.ja) := by decide
example : allgemeineBaulastAm ⟨2005, 9, 30⟩ false false = none ∧ allgemeineBaulastAm ⟨2005, 10, 1⟩ false false = some (Traeger.strassenerhalter) := by decide
example : asphaltierungFreilandAm ⟨2005, 9, 30⟩ true = none ∧ asphaltierungFreilandAm ⟨2005, 10, 1⟩ true = some (Traeger.gemeinde) := by decide
example : grenzstrasseAnteileAm ⟨2005, 9, 30⟩ .nein 2 = none ∧ grenzstrasseAnteileAm ⟨2005, 10, 1⟩ .nein 2 = some (1, 1)
    ∧ grenzstrasseAnteileAm ⟨2005, 10, 1⟩ .ja 2 = none := by decide

end AustrianLawLean.BgldStrG.Baulast
