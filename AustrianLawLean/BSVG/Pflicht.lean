import AustrianLawLean.BSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.Pflicht
import AustrianLawLean.GSVG.BeginnEnde
import AustrianLawLean.Grundlagen.Wertung

/-!
# BSVG: Pflichtversicherung in der Kranken- und Pensionsversicherung (§§ 1 bis 2b)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 1 (`NOR40006008`), § 1a
(`NOR40060094`), § 1b (`NOR40060095`), § 1c (`NOR40230076`), § 2 (`NOR40264412`), § 2a (`NOR40114605`), § 2b
(`NOR40114606`). BGBl. I Nr. 146/2026 (ab 1. Jänner 2027) ändert nur § 24 Abs 6 und keinen dieser Paragraphen; die
Fassungen zum 1. Jänner 2027 sind im RIS dieselben.

Zitate:
* **§ 2 Abs 1 Z 3 BSVG:** „sofern keine Betriebsführung auf gemeinsame Rechnung und Gefahr der Eheleute oder eingetragenen
  PartnerInnen vorliegt und er/sie nicht auf Grund dieser Beschäftigung nach § 4 ASVG pflichtversichert ist“.
* **§ 2 Abs 2 Satz 1 BSVG:** „nur, wenn der nach dem Bewertungsgesetz 1955 festgestellte Einheitswert des
  land(forst)wirtschaftlichen Betriebes den Betrag von 1 500 € erreicht oder übersteigt.“
* **§ 2 Abs 7 Satz 1 BSVG:** „sie wird als hauptberuflich ausgeübt vermutet, wenn sie 1. der Bestreitung des
  Lebensunterhaltes dient oder 2. länger als 20 Stunden pro Woche erfolgt oder 3. mehr Zeitaufwand erfordert als eine
  weitere gleichzeitig ausgeübte Beschäftigung.“
* **§ 2 Abs 7 Schlussteil BSVG:** „Für die Dauer einer Schul- oder Berufsausbildung – mit Ausnahme einer
  land(forst)wirtschaftlichen Heimpraxis und Heimlehre – ist die Hauptberuflichkeit jedenfalls ausgeschlossen.“

Ergänzend gelesen (nicht gehasht): die Übergangsbestimmungen §§ 279, 337, 338, 348 und 363 BSVG und Anlage 2 BSVG
(Geltung ab 1. Juli 2021). §§ 279, 337 und 363 Abs 5 halten Personen am alten Stand (Versicherungsgrenze, Hauptfeststellung
2014), solange sich der Sachverhalt oder die Fläche nicht ändert: Die Funktionen rechnen nur die geltende Grenze und geben
für solche Fälle offen aus (Eingabe `altfall`). § 348 Abs 2 Z 2 nimmt § 2 Abs 7 für am 31. Dezember 2014 bestehende
Pflichtversicherungen nach § 2 Abs 1 Z 2 aus, solange der Sachverhalt gleich bleibt. Ein Verordnungstext zu den
Versicherungsgrenzen ist zu §§ 1 bis 2b nicht nötig: Die Beträge stehen im Gesetz.

## Rechtsprechung

VwGH-Rechtssätze abgefragt für „BSVG §2“ (393 Treffer, die ersten zehn gelesen) und „BSVG §2 Abs7“ (5 Treffer, gelesen);
OGH-Rechtssätze zu §§ 1 bis 2b gelesen (Abfragen nach Norm).
* VwGH 14. 10. 2026, Ra 2026/08/0087 (ECLI:AT:VWGH:2026:RA2026080087.L02): Auf eine Gewinnerzielungsabsicht komme es für die
  Pflichtversicherung nicht an, auch ein als Hobby betriebener Betrieb über dem Mindesteinheitswert sei versichert.
* VwGH 19. 11. 2024, Ra 2023/08/0141 (ECLI:AT:VWGH:2024:RA2023080141.L02): Für die Zeit, in der die Vermutung des § 2 Abs 1 Z 1
  Satz 2 beim Verpächter wirke, könne beim Pächter keine Pflichtversicherung aus diesen Flächen eintreten.
* VwGH 21. 1. 2026, Ra 2025/08/0122 (ECLI:AT:VWGH:2026:RA2025080122.L01): Die Vermutung erfasse nur forstwirtschaftlich
  bewertete Grundstücke, nicht das landwirtschaftliche Vermögen.
* VwGH 20. 11. 2025, Ro 2022/08/0008 (ECLI:AT:VWGH:2025:RO2022080008.J07): Bei einer Gesellschaft bürgerlichen Rechts sei der
  reine Innengesellschafter einer bloßen Innengesellschaft kein Betriebsführer; bei einer Außengesellschaft seien es alle
  (ECLI:AT:VWGH:2025:RO2022080008.J08).
* VwGH 17. 10. 2023, Ra 2022/08/0125 (ECLI:AT:VWGH:2023:RA2022080125.L01): § 2 Abs 7 Z 3 setze eine weitere Beschäftigung voraus;
  die Vermutung greife nur, wenn beide Tätigkeiten zusammen mehr als 20 Wochenstunden umfassten.
* OGH 26. 3. 1996, 10ObS54/96 (RS0104947): »Eine natürliche Person führt auch dann einen landwirtschaftlichen Betrieb auf ihre
  Rechnung und Gefahr, wenn sie nicht persönlich (mit)arbeitet«.
* OGH 9. 10. 1986, 6Ob543/86 (RS0085740): »Die Pflichtversicherung hängt nicht vom Eigentum an den Liegenschaften ab.«
* OGH 26. 3. 1996, 10ObS54/96 (RS0104948): eine nicht verbücherte Gütergemeinschaft unter Lebenden wirke wie eine
  Betriebsführung auf gemeinsame Rechnung und Gefahr (Eingabe `gemeinsameRechnung`).
* OGH 17. 9. 1991, 10ObS214/91 (RS0085746): Ein Internatsschüler könne in der Schulzeit nicht hauptberuflich im Betrieb tätig
  sein (heute im Wortlaut des § 2 Abs 7).
* OGH 22. 10. 1991, 10ObS265/91 (RS0060437): ein land(forst)wirtschaftliches Nebengewerbe müsse dem Betrieb untergeordnet sein
  (Eingabe `anlage2`, **Analogie**: älterer Stand des § 2).
* Nicht angewendet: RS0085256 und RS0085763 betreffen die frühere Fassung des § 2a (nur ein Ehegatte versichert).

## Spannungen

### Vermutung der Hauptberuflichkeit bei zwei Tätigkeiten
**Art:** Einschränkung.
**Wortlaut:** § 2 Abs 7 Z 3: „mehr Zeitaufwand erfordert als eine weitere gleichzeitig ausgeübte Beschäftigung.“
**Rechtsprechung:** Ra 2022/08/0125 (ECLI:AT:VWGH:2023:RA2022080125.L01): nur, wenn beide zusammen mehr als 20 Wochenstunden
umfassen.
**Modell:** `vermutungHauptberuf` folgt der Rechtsprechung; unter dieser Summe entscheidet die Wertung.

**Lesarten.**
* § 2 Abs 2 spricht nur von den Personen nach Abs 1 Z 1. Für Kinder, Ehegatten und Übergeber (Z 2 bis 4) eines Betriebes unter
  der Grenze ist das Ergebnis deshalb offen, nicht ja; die Gesellschafter nach Z 1a nennt Abs 2 nicht (vgl. § 3 Abs 2, der sie
  ausdrücklich ausnimmt), dort gilt keine Grenze.
* §§ 2a und 2b versichern beide „im Sinne des § 2“. Ob die Ausnahme der Z 3 (ASVG aus derselben Beschäftigung) mitgilt, ist
  offen.

**Abweichungen vom GSVG.** Das BSVG kennt eine Versicherungsgrenze nach dem Einheitswert statt der Kammermitgliedschaft, eine
Vermutung für Waldflächen, Familienangehörige als eigene Pflichtversicherte und ein Mindestalter von 15 Jahren in der
Kranken-, nicht nur in der Pensionsversicherung (nur für die Gruppe Z 2).

## Befunde

* **Hobby zählt (`hobby_zaehlt`):** Wer einen Betrieb über 1 500 Euro Einheitswert auf eigene Rechnung führt, ist unabhängig
  von der Gewinnabsicht in der Kranken- und Pensionsversicherung versichert, wenn keine Ausnahme greift.
* **Ausbildung schließt aus (`ausbildung_schliesst_aus`):** Während Schule oder Berufsausbildung ist niemand hauptberuflich
  beschäftigt, außer in Heimpraxis oder Heimlehre.
* **Ehegatten beide (`ehegatten_beide`):** Bei gemeinsamer Betriebsführung sind beide versichert.

## Annahmen

(1) Funktionen rechnen den Stand am 31. Dezember 2026; für Altfälle nach den Übergangsbestimmungen siehe oben. (2) Alter in
vollendeten Lebensjahren am Stichtag; Arbeitszeit in Minuten je Woche. (3) Ausnahmen nach § 5 sind als Eingabe
`ausgenommen` zu übergeben (`BSVG.Ausnahmen.ausgenommenNachP5`).

## Mutationstest

`tools/mutiere.py`: Überlebende sind vertauschte Argumente symmetrischer Verknüpfungen (`Wertung.und`) und
`0 ≤ andereMinuten` statt `0 < andereMinuten` in `vermutungHauptberuf` (gleichwertig: ohne weitere Beschäftigung verlangt
die Summe schon mehr als 20 Stunden im Betrieb). `apgVorbehalt` reicht an das GSVG weiter und hat keinen Mutanten.

## Nicht modelliert

@nicht-modelliert p1/t1: Geltungsbereich; die Versicherung begründen erst die §§ 2 bis 4a, die gerechnet werden
@nicht-modelliert p1b/t1/satz1: Auslegungsregel zur Sprache ohne eigene Rechtsfolge
@nicht-modelliert p1b/t1/satz2: Anwendungsregel zur Sprachform ohne eigene Rechtsfolge
@nicht-modelliert p1c/t1/satz1: Hinweis auf umgesetzte Richtlinien, die Regeln stehen in anderen Paragraphen
@nicht-modelliert p1c/z1: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z2: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z3: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z4: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z5: Verweis auf § 3b ASVG ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p2/abs1/satz1: Einleitung der Aufzählung; die Tatbestände und die Grenze rechnen die Funktionen und `pflichtKvPv`
@nicht-modelliert p2/abs2/satz5: Anmerkung zur Aufhebung des Abs 3, kein Normtext
@nicht-modelliert p2a/abs2/satz2: Anmerkung zur Aufhebung des Abs 3, kein Normtext

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a bis 2b BSVG, VwGH Ra 2026/08/0087, Ra 2022/08/0125, Ro 2022/08/0008 | `hobby_zaehlt`, `ausbildung_schliesst_aus`, `ehegatten_beide`, `einheitswert_grenzen`, `alter_fuenfzehn`

namespace AustrianLawLean.BSVG.Pflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GSVG.BeginnEnde (naechsterErster)

/-- § 1a: Vorbehalt des APG für das Leistungsrecht der Pensionsversicherung (gleiche Voraussetzungen wie § 1a GSVG).
    `false` heißt: keiner der beiden Tatbestände.
    @key p1a/abs1, p1a/abs2 -/
def apgVorbehalt (erstmalsPensionsversichert geburt : Datum) (monateBisEnde2004 : Nat) : Bool :=
  GSVG.Pflicht.apgVorbehalt erstmalsPensionsversichert geburt monateBisEnde2004

/-! ## § 2 Abs 1: die Tatbestände -/

/-- § 2 Abs 1 Z 1 Satz 1: Wer einen Betrieb im Sinne des Landarbeitsgesetzes 2021 auf seine Rechnung und Gefahr führt oder
    führen lässt. Persönliche Mitarbeit und Eigentum sind nicht nötig (RS0104947, RS0085740).
    @key p2/abs1/z1/satz1 -/
def betriebsfuehrer (lagBetrieb aufEigeneRechnungUndGefahr : Bool) : Bool := lagBetrieb && aufEigeneRechnungUndGefahr

/-- § 2 Abs 1 Z 1 mit Ro 2022/08/0008 (Gesellschaft bürgerlichen Rechts): Ein Gesellschafter einer Außengesellschaft ist
    Betriebsführer, bei bloßer Innengesellschaft nur, wer im eigenen Namen Geschäfte abschließt. -/
def gesbrBetriebsfuehrer (aussengesellschaft handeltImEigenenNamen : Bool) : Bool := aussengesellschaft || handeltImEigenenNamen

/-- § 2 Abs 1 Z 1 Satz 3: Gegenbeweis gegen die Vermutung ist für Zeiten unzulässig, die länger als einen Monat vor der
    Meldung des widersprechenden Sachverhalts liegen.
    @key p2/abs1/z1/satz3 -/
def gegenbeweisZulaessig (zeit meldung : Datum) : Bool := !(Datum.lt (zeit.plusMonate 1) meldung)

/-- § 2 Abs 1 Z 1 Satz 2 und 3: Wird vermutet, dass das Grundstück auf Rechnung und Gefahr der Berechtigten bewirtschaftet
    wird? Nur für forstwirtschaftlich bewertete Grundstücke (sonst offen: die tatsächliche Betriebsführung zählt).
    `widerlegt`: Ergebnis des Gegenbeweises.
    @key p2/abs1/z1/satz2 -/
def forstVermutung (forstlichBewertet : Bool) (widerlegt : Wertung) (zeit meldung : Datum) : Wertung :=
  if !forstlichBewertet then .offen
  else if !gegenbeweisZulaessig zeit meldung then .ja
  else Wertung.nicht widerlegt

/-- § 2 Abs 1 Z 1a: Gesellschafter einer OG und unbeschränkt haftende Gesellschafter einer KG, wenn die Führung eines
    land(forst)wirtschaftlichen Betriebes zum Unternehmensgegenstand zählt.
    @key p2/abs1/z1a -/
def gesellschafterZ1a (ogGesellschafterOderKomplementaer unternehmensgegenstandLuf : Bool) : Bool :=
  ogGesellschafterOderKomplementaer && unternehmensgegenstandLuf

/-! ### Nebentätigkeiten (§ 2 Abs 1 Z 1 Satz 4) -/

/-- Die Tätigkeiten der lit a bis e. -/
inductive Neben where
  /-- lit a: land(forst)wirtschaftliche Nebengewerbe (§ 2 Abs 1 Z 2 GewO 1994). -/
  | nebengewerbe
  /-- lit b: Buschenschank (§ 2 Abs 1 Z 5 GewO 1994). -/
  | buschenschank
  /-- lit c: Tätigkeiten nach § 2 Abs 1 Z 7 bis 9 GewO 1994 mit sachlichem Naheverhältnis zum Betrieb. -/
  | gewoSieben
  /-- lit d: Tätigkeiten nach § 4 Abs 5 Z 7 Landarbeitsgesetz 2021. -/
  | lagTaetigkeit
  /-- lit e: Einstellen von Einstellpferden. -/
  | einstellpferde
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 1 Satz 4: Erstreckt sich die Pflichtversicherung auf die Tätigkeit? Nur neben einer die Pflichtversicherung
    begründenden Betriebsführung; `anlage2`: die Maßgaben der Anlage 2 sind erfüllt (Wertung, sonst offen); lit c braucht das
    sachliche Naheverhältnis. Kein `nein` aus einer nicht erfüllten Anlage 2: eine andere Versicherung bleibt möglich.
    @key p2/abs1/z1/satz4, p2/abs1/z1/lita, p2/abs1/z1/litb, p2/abs1/z1/litc, p2/abs1/z1/litd, p2/abs1/z1/lite
    @key p2/abs1/z1/s1 -/
def erstrecktSichAuf (pflichtbegruendendeBetriebsfuehrung : Bool) (t : Neben) (naheverhaeltnis anlage2 : Wertung) : Wertung :=
  if !pflichtbegruendendeBetriebsfuehrung then .nein
  else
    let rest := if anlage2 = .ja then .ja else .offen
    match t with
    | .gewoSieben => Wertung.und naheverhaeltnis rest
    | _ => rest

/-- Anlage 2 Z 1.1 BSVG: höchstens 25 Einstellpferde und höchstens 2 je Hektar landwirtschaftlich genutzter Fläche
    (`flaecheAr` in Ar) in der Region. -/
def einstellpferdeNachAnlage2 (pferde flaecheAr : Nat) (flaechenInRegion : Bool) : Bool :=
  decide (pferde ≤ 25) && decide (50 * pferde ≤ flaecheAr) && flaechenInRegion

/-- Anlage 2 Z 8 BSVG: Tätigkeiten im eingeschränkten Umfang durch den Betriebsführer oder in seinem Auftrag durch
    hauptberuflich Beschäftigte, Erträge fließen dem Betrieb zu, kein Dienstverhältnis. -/
def eingeschraenkteTaetigkeit (durchFuehrerOderAuftrag ertraegeImBetrieb keinDienstverhaeltnis : Bool) : Bool :=
  durchFuehrerOderAuftrag && ertraegeImBetrieb && keinDienstverhaeltnis

/-! ### Familienangehörige (Z 2 bis 4) -/

/-- § 2 Abs 1 Z 2: Kinder, Enkel, Wahl-, Stief- und Schwiegerkinder einer Person nach Z 1, hauptberuflich im Betrieb.
    @key p2/abs1/z2 -/
def kinderZ2 (verwandtZuZ1 : Bool) (hauptberuflich : Wertung) : Wertung := Wertung.und (.ofBool verwandtZuZ1) hauptberuflich

/-- § 2 Abs 1 Z 3: Ehegatte oder eingetragener Partner, hauptberuflich im Betrieb des anderen, ohne gemeinsame
    Betriebsführung und nicht schon wegen dieser Beschäftigung nach § 4 ASVG versichert.
    @key p2/abs1/z3 -/
def ehegatteZ3 (ehegatteOderPartner gemeinsameRechnung : Bool) (hauptberuflich : Wertung) (asvgAusBeschaeftigung : Bool) :
    Wertung :=
  Wertung.und (.ofBool (ehegatteOderPartner && !gemeinsameRechnung && !asvgAusBeschaeftigung)) hauptberuflich

/-- § 2 Abs 1 Z 4: Nach der Übergabe verbleibende Eltern, Großeltern, Wahl-, Stief- und Schwiegereltern, hauptberuflich,
    nicht schon auf Grund dieser oder einer anderen Tätigkeit pensionsversichert. Die Schwägerschaft bleibt auch nach dem Tod
    der begründenden Person bestehen.
    @key p2/abs1/z4 -/
def uebergeberZ4 (elternGeneration nachUebergabe : Bool) (hauptberuflich : Wertung) (schonPensionsversichert : Bool) : Wertung :=
  Wertung.und (.ofBool (elternGeneration && nachUebergabe && !schonPensionsversichert)) hauptberuflich

/-! ## § 2 Abs 2: Versicherungsgrenze nach dem Einheitswert -/

/-- § 2 Abs 2 Satz 1 und 2 für die Personen nach Z 1: `ew` in Euro, `none`, wenn das Finanzamt Österreich keinen Einheitswert
    des land(forst)wirtschaftlichen Vermögens feststellt. Darunter entscheidet, ob sie überwiegend vom Ertrag leben. `altfall`:
    eine Übergangsbestimmung (§§ 279, 337, 363 Abs 5) hält den früheren Stand, dann offen.
    @key p2/abs2/satz1, p2/abs2/satz2 -/
def einheitswertGrenze (ew : Option Nat) (lebtUeberwiegendDavon : Wertung) (altfall : Bool) : Wertung :=
  if altfall then .offen
  else match ew with
    | some e => if 1500 ≤ e then .ja else lebtUeberwiegendDavon
    | none => lebtUeberwiegendDavon

/-- § 2 Abs 2 Satz 3 und 4: Der maßgebliche Einheitswert: nach § 23 Abs 3 lit b geteilt und auf volle 100 Euro abgerundet;
    Ehegatten und eingetragene Partner nach §§ 2a und 2b mit dem gesamten Wert (Satz 4). Weitere Zurechnungen des § 23 Abs 3
    (Verpachtung, Zupachtung, Übertragung) sind hier nicht gerechnet, `ew` enthält sie.
    @key p2/abs2/satz3, p2/abs2/satz4 -/
def massgeblicherEw (ew zaehler nenner : Nat) (nachP2aOderP2b : Bool) : Nat :=
  Beitragsgrundlage.ewAnteil ew zaehler nenner nachP2aOderP2b

/-- § 2 Abs 2 Satz 3 mit § 23 Abs 5 (auch § 3 Abs 2 Schlussteil): Ab wann eine Änderung des Einheitswertes wirkt.
    `flaechenaenderung`: am Monatsersten nach der Änderung; sonst am ersten Tag des Kalendervierteljahres nach der
    Zustellung des Bescheides des Finanzamtes (`tag` ist dann die Zustellung). -/
def ewWirksamAb (flaechenaenderung : Bool) (tag : Datum) : Datum :=
  if flaechenaenderung then naechsterErster tag
  else if tag.monat ≤ 3 then ⟨tag.jahr, 4, 1⟩
  else if tag.monat ≤ 6 then ⟨tag.jahr, 7, 1⟩
  else if tag.monat ≤ 9 then ⟨tag.jahr, 10, 1⟩
  else ⟨tag.jahr + 1, 1, 1⟩

/-! ## § 2 Abs 4: Mindestalter -/

/-- Versicherungszweig. -/
inductive Zweig where
  | kranken
  | pension
  deriving DecidableEq, Repr

/-- Gruppe der Pflichtversicherten. -/
inductive Gruppe where
  | z1
  | z1a
  | z2
  | z3
  | z4
  /-- Ehegatten oder eingetragene Partner nach §§ 2a, 2b Abs 1. -/
  | ehegatten
  deriving DecidableEq, Repr

/-- § 2 Abs 4: In der Krankenversicherung gilt das Mindestalter von 15 Jahren für Z 2, in der Pensionsversicherung für Z 1,
    1a und 2.
    @key p2/abs4/satz1, p2/abs4/lita, p2/abs4/litb, p2/abs4/s1 -/
def alterErfuellt (z : Zweig) (g : Gruppe) (alter : Nat) : Bool :=
  match z, g with
  | .kranken, .z2 => decide (15 ≤ alter)
  | .pension, .z1 | .pension, .z1a | .pension, .z2 => decide (15 ≤ alter)
  | _, _ => true

/-- Gesamtergebnis nach § 2 Abs 1, 2 und 4: Tatbestand der Gruppe, Grenze nach Abs 2 (nur Z 1 und die Ehegatten; für Z 2 bis 4
    führt ein Betrieb unter der Grenze zu offen), Alter nach Abs 4, keine Ausnahme nach § 5.
    `grenze` ist `einheitswertGrenze`, `ausgenommen` das Ergebnis des § 5. -/
def pflichtKvPv (z : Zweig) (g : Gruppe) (tatbestand grenze : Wertung) (alter : Nat) (ausgenommen : Wertung) : Wertung :=
  let grenzteil : Wertung :=
    match g with
    | .z1 | .ehegatten => grenze
    | .z1a => .ja
    | _ => if grenze = .ja then .ja else .offen
  Wertung.und (Wertung.und tatbestand grenzteil) (Wertung.und (.ofBool (alterErfuellt z g alter)) ausgenommen.nicht)

/-! ## § 2 Abs 5 bis 7 -/

/-- Fälle des § 2 Abs 5 im Verlassenschaftsverfahren nach dem Tod der Person nach Z 1. -/
inductive Verlass where
  /-- Z 1 lit a: beim Tod nach Z 2, 3 oder 4 Pflichtversicherte. -/
  | schonVersichert
  /-- Z 1 lit b: Voraussetzungen nach Z 2, 3 oder 4 treten erst während des Verfahrens ein. -/
  | trittWaehrendEin
  /-- Z 2: beim Tod vorhandene Angehörige nach § 78. -/
  | angehoerige78
  deriving DecidableEq, Repr

/-- § 2 Abs 5: Wer während des Verlassenschaftsverfahrens (weiter) versichert ist. `true` heißt: nach Abs 5 versichert;
    `false` heißt: nicht nach Abs 5.
    @key p2/abs5/satz1, p2/abs5/z1/satz1, p2/abs5/z1/lita, p2/abs5/z1/litb, p2/abs5/z2 -/
def imVerlassverfahren (z : Zweig) (fall : Verlass) (verfahrenLaeuft : Bool) : Bool :=
  verfahrenLaeuft &&
    (match fall, z with
     | .angehoerige78, .pension => false
     | _, _ => true)

/-- § 2 Abs 6: Berufliche Ausbildung in der Rehabilitation nach § 153, ohne Dienst- oder Lehrverhältnis, steht den
    Pflichtversicherten gleich, wenn keine Versicherung nach Abs 1 bis 5 besteht (gleiche Regel wie im GSVG).
    @key p2/abs6 -/
def rehaGleichgestellt (ausbildungNach153 dienstOderLehre schonVersichert : Bool) : Bool :=
  GSVG.Pflicht.rehaGleichgestellt ausbildungNach153 dienstOderLehre schonVersichert

/-- § 2 Abs 7 Satz 1 Z 1 bis 3: Greift die Vermutung der Hauptberuflichkeit? `betriebMinuten` und `andereMinuten` je Woche,
    `andereMinuten = 0` heißt keine weitere Beschäftigung. Z 3 nur mit mehr als 20 Stunden zusammen (Ra 2022/08/0125).
    @key p2/abs7/z1, p2/abs7/z2, p2/abs7/z3 -/
def vermutungHauptberuf (lebensunterhalt : Bool) (betriebMinuten andereMinuten : Nat) : Bool :=
  lebensunterhalt || decide (1200 < betriebMinuten) ||
    (decide (0 < andereMinuten) && decide (andereMinuten < betriebMinuten) && decide (1200 < betriebMinuten + andereMinuten))

/-- § 2 Abs 7: Hauptberuflichkeit. Schule oder Berufsausbildung schließen aus (außer Heimpraxis und Heimlehre); sonst
    entscheidet die Wertung nach wirtschaftlichem und zeitlichem Umfang, die Vermutung nur, wenn die Wertung offen ist.
    `altbestand2014`: am 31. Dezember 2014 bestehende Pflichtversicherung nach Z 2 mit unverändertem Sachverhalt (§ 348 Abs 2
    Z 2): dann gilt Abs 7 nicht.
    @key p2/abs7/satz1, p2/abs7/s1 -/
def hauptberuflich (ausbildung heimpraxisOderHeimlehre : Bool) (lebensunterhalt : Bool) (betriebMinuten andereMinuten : Nat)
    (umfang : Wertung) (altbestand2014 : Bool) : Wertung :=
  if altbestand2014 then umfang
  else if ausbildung && !heimpraxisOderHeimlehre then .nein
  else match umfang with
    | .offen => if vermutungHauptberuf lebensunterhalt betriebMinuten andereMinuten then .ja else .offen
    | w => w

/-! ## §§ 2a, 2b: Ehegatten und eingetragene Partner -/

/-- §§ 2a Abs 1 und 2b Abs 1: Gemeinsame Betriebsführung oder hauptberufliche Beschäftigung im Betrieb des anderen versichert
    beide (Pensions- bzw. Krankenversicherung). Ohne gemeinsame Rechnung, aber mit ASVG-Versicherung aus dieser
    Beschäftigung, ist es offen.
    @key p2a/abs1, p2b/abs1 -/
def ehegattenBeide (gemeinsameRechnung : Bool) (einerHauptberuflich : Wertung) (asvgAusBeschaeftigung : Bool) : Wertung :=
  if gemeinsameRechnung then .ja
  else if asvgAusBeschaeftigung then Wertung.und einerHauptberuflich .offen
  else einerHauptberuflich

/-- §§ 2a Abs 2 und 2b Abs 2: Beide als Kind oder Schwiegerkind hauptberuflich im selben Betrieb: beide nach § 2 Abs 1 Z 2
    versichert.
    @key p2a/abs2/satz1, p2b/abs2 -/
def beideAlsKinder (ersterHauptberuflich zweiterHauptberuflich : Wertung) : Wertung :=
  Wertung.und ersterHauptberuflich zweiterHauptberuflich

/-! ## Sätze -/

/-- Befund: Die Grenze liegt bei 1 500 Euro; darunter oder ohne Feststellung entscheidet der Lebensunterhalt, Altfälle sind
    offen. -/
theorem einheitswert_grenzen :
    einheitswertGrenze (some 1500) .nein false = .ja ∧ einheitswertGrenze (some 1499) .nein false = .nein ∧
    einheitswertGrenze (some 1499) .ja false = .ja ∧ einheitswertGrenze none .nein false = .nein ∧
    einheitswertGrenze none .offen false = .offen ∧ einheitswertGrenze (some 5000) .nein true = .offen := by decide

/-- Befund: Wer einen Betrieb über der Grenze führt, ist ohne Ausnahme versichert, auch ohne Gewinnabsicht. -/
theorem hobby_zaehlt :
    pflichtKvPv .pension .z1 (.ofBool (betriebsfuehrer true true)) (einheitswertGrenze (some 2000) .nein false) 30 .nein = .ja ∧
    pflichtKvPv .kranken .z1 (.ofBool (betriebsfuehrer true true)) (einheitswertGrenze (some 2000) .nein false) 30 .nein = .ja := by
  decide

/-- Befund: In Ausbildung ist niemand hauptberuflich, Heimpraxis und Heimlehre ausgenommen. -/
theorem ausbildung_schliesst_aus (l : Bool) (b a : Nat) (w : Wertung) :
    hauptberuflich true false l b a w false = .nein := by simp [hauptberuflich]

/-- Befund: Gemeinsame Betriebsführung versichert beide, auch wenn keiner mehr als 20 Stunden arbeitet. -/
theorem ehegatten_beide (w : Wertung) (asvg : Bool) : ehegattenBeide true w asvg = .ja := by simp [ehegattenBeide]

/-- Befund: Mit 14 noch nicht, mit 15 schon; für Z 3 und 4 gibt es kein Mindestalter. -/
theorem alter_fuenfzehn :
    alterErfuellt .kranken .z2 14 = false ∧ alterErfuellt .kranken .z2 15 = true ∧ alterErfuellt .kranken .z1 14 = true ∧
    alterErfuellt .pension .z1 14 = false ∧ alterErfuellt .pension .z1a 14 = false ∧ alterErfuellt .pension .z2 14 = false ∧
    alterErfuellt .pension .z1 15 = true ∧ alterErfuellt .pension .z3 14 = true ∧ alterErfuellt .pension .z4 14 = true := by
  decide

/-! ## Beispiele -/

example : apgVorbehalt ⟨2005, 1, 1⟩ ⟨1990, 1, 1⟩ 0 = true ∧ apgVorbehalt ⟨2000, 1, 1⟩ ⟨1954, 12, 31⟩ 100 = false := by
  decide

example : betriebsfuehrer true true = true ∧ betriebsfuehrer true false = false ∧ betriebsfuehrer false true = false ∧
    gesbrBetriebsfuehrer true false = true ∧ gesbrBetriebsfuehrer false true = true ∧
    gesbrBetriebsfuehrer false false = false ∧ gesellschafterZ1a true true = true ∧ gesellschafterZ1a true false = false ∧
    gesellschafterZ1a false true = false := by decide

example : gegenbeweisZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = true ∧ gegenbeweisZulaessig ⟨2026, 3, 9⟩ ⟨2026, 4, 10⟩ = false := by
  decide

example : forstVermutung false .ja ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧ forstVermutung true .ja ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    forstVermutung true .nein ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ forstVermutung true .offen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    forstVermutung true .ja ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

example : erstrecktSichAuf false .buschenschank .ja .ja = .nein ∧ erstrecktSichAuf true .nebengewerbe .nein .ja = .ja ∧
    erstrecktSichAuf true .buschenschank .nein .offen = .offen ∧ erstrecktSichAuf true .lagTaetigkeit .nein .nein = .offen ∧
    erstrecktSichAuf true .einstellpferde .nein .ja = .ja ∧ erstrecktSichAuf true .gewoSieben .ja .ja = .ja ∧
    erstrecktSichAuf true .gewoSieben .nein .ja = .nein ∧ erstrecktSichAuf true .gewoSieben .offen .ja = .offen ∧
    erstrecktSichAuf true .gewoSieben .ja .offen = .offen := by decide

example : einstellpferdeNachAnlage2 25 1250 true = true ∧ einstellpferdeNachAnlage2 26 5000 true = false ∧
    einstellpferdeNachAnlage2 25 1249 true = false ∧ einstellpferdeNachAnlage2 1 5000 false = false ∧
    eingeschraenkteTaetigkeit true true true = true ∧ eingeschraenkteTaetigkeit false true true = false ∧
    eingeschraenkteTaetigkeit true false true = false ∧ eingeschraenkteTaetigkeit true true false = false := by decide

example : kinderZ2 true .ja = .ja ∧ kinderZ2 false .ja = .nein ∧ kinderZ2 true .offen = .offen ∧
    ehegatteZ3 true false .ja false = .ja ∧ ehegatteZ3 true true .ja false = .nein ∧ ehegatteZ3 true false .ja true = .nein ∧
    ehegatteZ3 false false .ja false = .nein ∧ uebergeberZ4 true true .ja false = .ja ∧
    uebergeberZ4 true true .ja true = .nein ∧ uebergeberZ4 true false .ja false = .nein ∧
    uebergeberZ4 false true .ja false = .nein := by decide

example : massgeblicherEw 9999 1 2 false = 4900 ∧ massgeblicherEw 9999 1 2 true = 9900 ∧
    massgeblicherEw 3000 1 3 false = 1000 := by decide

example : ewWirksamAb true ⟨2026, 3, 5⟩ = ⟨2026, 4, 1⟩ ∧ ewWirksamAb true ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧
    ewWirksamAb false ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ ∧ ewWirksamAb false ⟨2026, 4, 1⟩ = ⟨2026, 7, 1⟩ ∧
    ewWirksamAb false ⟨2026, 6, 30⟩ = ⟨2026, 7, 1⟩ ∧ ewWirksamAb false ⟨2026, 7, 1⟩ = ⟨2026, 10, 1⟩ ∧
    ewWirksamAb false ⟨2026, 9, 30⟩ = ⟨2026, 10, 1⟩ ∧ ewWirksamAb false ⟨2026, 10, 1⟩ = ⟨2027, 1, 1⟩ := by decide

example : pflichtKvPv .pension .z1 .ja .nein 30 .nein = .nein ∧ pflichtKvPv .pension .z1 .ja .ja 30 .ja = .nein ∧
    pflichtKvPv .pension .z1 .ja .ja 14 .nein = .nein ∧ pflichtKvPv .pension .z1 .nein .ja 30 .nein = .nein ∧
    pflichtKvPv .pension .z1 .offen .ja 30 .nein = .offen ∧ pflichtKvPv .pension .z1 .ja .offen 30 .nein = .offen ∧
    pflichtKvPv .pension .z1 .ja .ja 30 .offen = .offen ∧ pflichtKvPv .pension .z2 .ja .ja 30 .nein = .ja ∧
    pflichtKvPv .pension .z2 .ja .nein 30 .nein = .offen ∧ pflichtKvPv .kranken .z3 .ja .nein 30 .nein = .offen ∧
    pflichtKvPv .kranken .z4 .ja .ja 30 .nein = .ja ∧ pflichtKvPv .kranken .z1a .ja .nein 30 .nein = .ja ∧
    pflichtKvPv .kranken .ehegatten .ja .nein 30 .nein = .nein ∧ pflichtKvPv .kranken .ehegatten .ja .ja 30 .nein = .ja := by
  decide

example : imVerlassverfahren .kranken .angehoerige78 true = true ∧ imVerlassverfahren .pension .angehoerige78 true = false ∧
    imVerlassverfahren .pension .schonVersichert true = true ∧ imVerlassverfahren .kranken .trittWaehrendEin true = true ∧
    imVerlassverfahren .kranken .schonVersichert false = false := by decide

example : rehaGleichgestellt true false false = true ∧ rehaGleichgestellt true true false = false ∧
    rehaGleichgestellt true false true = false ∧ rehaGleichgestellt false false false = false := by decide

example : vermutungHauptberuf true 0 0 = true ∧ vermutungHauptberuf false 1200 0 = false ∧
    vermutungHauptberuf false 1201 0 = true ∧ vermutungHauptberuf false 660 600 = true ∧
    vermutungHauptberuf false 480 420 = false ∧ vermutungHauptberuf false 600 600 = false ∧
    vermutungHauptberuf false 660 540 = false ∧ vermutungHauptberuf false 600 700 = false ∧
    vermutungHauptberuf false 1200 0 = false ∧ vermutungHauptberuf false 1200 1 = true ∧
    vermutungHauptberuf false 700 501 = true ∧ vermutungHauptberuf false 700 700 = false := by decide

example : hauptberuflich false false false 1201 0 .offen false = .ja ∧ hauptberuflich false false false 1201 0 .nein false = .nein ∧
    hauptberuflich false false false 0 0 .ja false = .ja ∧ hauptberuflich false false false 0 0 .offen false = .offen ∧
    hauptberuflich true true false 1201 0 .offen false = .ja ∧ hauptberuflich true false false 1201 0 .ja false = .nein ∧
    hauptberuflich true false false 1201 0 .offen true = .offen ∧ hauptberuflich false false true 0 0 .offen false = .ja := by
  decide

example : ehegattenBeide false .ja false = .ja ∧ ehegattenBeide false .nein false = .nein ∧ ehegattenBeide false .ja true = .offen ∧
    ehegattenBeide false .nein true = .nein ∧ beideAlsKinder .ja .ja = .ja ∧ beideAlsKinder .ja .nein = .nein ∧
    beideAlsKinder .offen .ja = .offen := by decide

end AustrianLawLean.BSVG.Pflicht
