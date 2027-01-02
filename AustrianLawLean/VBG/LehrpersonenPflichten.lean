import AustrianLawLean.BDG.LehrerDienst
import AustrianLawLean.VBG.Dienstzeit

/-!
# Vertragslehrpersonen: Arbeitszeit, Supplieren, Administration, Verwendung, Geheimhaltung, Sabbatical, Ferien und Urlaub (§§ 40a bis 42a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 40a (`NOR40277175`), § 40b (`NOR40277178`), § 41 (`NOR40265675`), § 41a (`NOR40270966`), § 42 (`NOR40185717`), § 42a (`NOR40230349`).
Personenkreis: Vertragslehrpersonen des Bundes im Pädagogischen Dienst; nicht Beamte (dort BDG §§ 210 bis 219a und das
Bundeslehrer-Lehrverpflichtungsgesetz) und nicht Landesvertragslehrpersonen.

Zitate:
* **§ 40a Abs 3 VBG (Auszug):** „Die Unterrichtsverpflichtung einer vollbeschäftigten Vertragslehrperson beträgt 24 Wochenstunden.“
* **§ 40a Abs 7 VBG:** „Aus wichtigen Gründen kann die Vertragslehrperson verhalten werden, über das Ausmaß von 22 Wochenstunden hinaus regelmäßigen Unterricht im Ausmaß von bis zu drei weiteren Wochenstunden (Mehrdienstleistungen) zu erteilen.“
* **§ 42a Abs 2 VBG (Auszug):** „Anspruch auf einen Urlaub während der Hauptferien, der frühestens nach Abwicklung der sie betreffenden Schlussgeschäfte beginnt und mit dem Montag vor Beginn des folgenden Schuljahres endet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, erste zehn Treffer): `"VBG §40a"`, `"VBG §40b"`, `"VBG §41a"`,
`"VBG §42a"` (je 0), `"VBG §41"` (1), `"VBG §42"` (3). VwGH und VfGH nicht abgefragt.
* **OGH RS0081853 (4 Ob 52/61):** zu § 41 in früherer Fassung (Gehaltserhöhung nach Prüfung); der heutige § 41 nicht betroffen.
* **OGH RS0121865, RS0108903, RS0031192:** zu § 42 in früherer Fassung (Überstellung, Entlohnungsschema I L/II L) oder Krankenstand; der
  heutige § 42 (Sabbatical) nicht betroffen.

## Spannungen

### § 40a Abs 7 und § 47 Abs 1: Mehrdienstleistung zwischen 22 und 24 Wochenstunden
**Art:** Wortlaut.
**Wortlaut:** § 40a Abs 7 nennt Unterricht über 22 Wochenstunden hinaus ‚Mehrdienstleistungen‘; § 47 Abs 1 vergütet erst über 24 Wochenstunden.
**Rechtsprechung:** keine gefunden (Abfragen „VBG §40a“, „VBG §47“). **Modell:** die Verhaltung zum Unterricht rechnet dieses Modul; die Vergütung
rechnet `VBG.LehrpersonenEntgelt` nach dem Wortlaut des § 47.

### § 40a Abs 16: 11 Wochenstunden und die Grenze von 50 %
**Art:** Wortlaut.
**Wortlaut:** Satz 1 rechnet je Wochenstunde 4,545 %, Satz 3 verlangt für Beauftragungen mindestens 50 %; elf Stunden (die Hälfte von 22) ergeben rechnerisch 49,995 %.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §40a“, 0 Treffer). **Modell:** das Beschäftigungsausmaß ist Eingabe, ohne Rundung.

## Befunde

* Eine Vertragslehrperson darf aus wichtigen Gründen höchstens drei Wochenstunden über 22 hinaus regelmäßig unterrichten (`vbg_lp_mehrdienst_hoechstens_drei`).
* Unterricht ohne Lehrbefähigung für länger als ein Semester braucht die Zustimmung (`vbg_lp_fachfremd_laenger_als_semester`).

## Annahmen

* Wochenstunden werden in Zehntelstunden übergeben, Beratungsstunden und Anteile in Tausendstel.
* Bei zwei beauftragten Wochenstunden aus den Aufgaben des § 40a Abs 3 Z 1 bis 4 bleibt keine Wochenstunde für die qualifizierte Beratungstätigkeit (0 Stunden); Abs 4 nennt diesen Fall nicht.
* § 42 Z 1 mit § 20a: die Freistellung von höchstens zwölf Monaten ist genau ein volles Schuljahr.

## Nicht modelliert

* Pflichten ohne Zahl (§ 40a Abs 1, 9 bis 11, 13, 14) und Zuständigkeiten (Abs 15) sind je Stelle unten begründet.
* Urlaubsersatzleistung (§ 42a Abs 8 mit § 13e GehG): das Gehaltsgesetz ist noch nicht formalisiert.

## Mutation

`tools/mutiere.py` (2. Jänner 2027). Überlebt nur ein gleichwertiger Mutant in `sabbatical` (elf statt zwölf Monate: die Prüfung unterscheidet sie nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40a bis 42a VBG (Unterrichtsverpflichtung, Supplieren, Verwendung, Sabbatical, Urlaub) | `vbg_lp_mehrdienst_hoechstens_drei`, `vbg_lp_fachfremd_laenger_als_semester`, `vbg_lp_pflege_hoechstens_24`

namespace AustrianLawLean.VBG.LehrpersonenPflichten

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Unterrichtsverpflichtung und Aufgaben (§ 40a)

@nicht-modelliert p40a/abs1: Wahrnehmungspflicht ohne Zahl
@nicht-modelliert p40a/abs2/satz1: Begriff der pädagogischen Kernaufgaben
@nicht-modelliert p40a/abs2/z1/satz1: Begriff der unterrichtlichen Aufgaben
@nicht-modelliert p40a/abs2/z1/lita: Aufzählung zum Begriff
@nicht-modelliert p40a/abs2/z1/litb: Aufzählung zum Begriff
@nicht-modelliert p40a/abs2/z2: Aufzählung zum Begriff
@nicht-modelliert p40a/abs3/z1: Aufgabe des Klassenvorstands, zählt in die Wochenstunden nach Satz 3
@nicht-modelliert p40a/abs3/z2: Mentoring, zählt nach Satz 3
@nicht-modelliert p40a/abs3/z3: Praxisschulunterricht, zählt nach Satz 3
@nicht-modelliert p40a/abs3/z4: Aufgaben nach Anlage 3, zählen nach Satz 3
@nicht-modelliert p40a/abs3/z5: qualifizierte Beratungstätigkeit, Stunden nach Abs 4
@nicht-modelliert p40a/abs4/satz3: Ausweisung in der Lehrfächerverteilung, Organisationspflicht
@nicht-modelliert p40a/abs4/satz4: Zweckbestimmung mit ‚insbesondere‘
@nicht-modelliert p40a/abs4/satz5: regelmäßig oder geblockt, Anordnungsfrage
@nicht-modelliert p40a/abs6/satz1: Verweis auf Abs 3 mit Gesamtjahresstunden einer Vergleichsperson, ohne Zahl
@nicht-modelliert p40a/abs6/z1: Aufzählung der betroffenen Schulen
@nicht-modelliert p40a/abs6/z2: Aufzählung der betroffenen Schulen
@nicht-modelliert p40a/abs6/z3: Aufzählung der betroffenen Schulen
@nicht-modelliert p40a/abs6/s1/satz1: Jahresstundenvergleich, Vergleichsperson ist Eingabe ohne Regel
@nicht-modelliert p40a/abs6/s1/satz2: Begriff der nicht ganzjährig geführten Schulen mit ‚insbesondere‘
@nicht-modelliert p40a/abs6/s1/satz3: Abgeltung in Höhe des Mittelwerts, Bemessung nicht geregelt
@nicht-modelliert p40a/abs8/satz1: Vertretungspflicht ohne Zahl; Vergütung in § 47
@nicht-modelliert p40a/abs8/satz2: ‚sollen‘ nach Möglichkeit seltener, Ermessen ohne Zahl
@nicht-modelliert p40a/abs9: Gliederung der sonstigen Aufgaben
@nicht-modelliert p40a/abs10/satz1: Aufzählung mit ‚insbesondere‘
@nicht-modelliert p40a/abs10/satz2: Festlegung durch die Schulleitung, Ermessen
@nicht-modelliert p40a/abs11: Aufzählung mit ‚insbesondere‘
@nicht-modelliert p40a/abs13: Verhaltenspflicht ohne Zahl
@nicht-modelliert p40a/abs14: Aufgaben in Spezialfunktionen auf Anordnung, ohne Zahl
@nicht-modelliert p40a/abs15/satz1: Verordnungs- und Bestimmungszuständigkeit
@nicht-modelliert p40a/abs15/satz2: Maßstab der Belastung, Ermessen
@nicht-modelliert p40a/abs17/s1/satz2: Stichtag für die Zählung, Eingabe der Zahl
-/

/-- § 40a Abs 3 Satz 2: Angerechnete Unterrichtsstunden (Zehntel). Auf der Sekundarstufe 2 zählen Stunden in Gegenständen der
    Lehrverpflichtungsgruppen I und II mit 1,1. -/
def angerechneteZehntelstunden (sekundar2Gruppe1oder2 sonstige : Nat) : Nat := 11 * sekundar2Gruppe1oder2 + 10 * sonstige

example : angerechneteZehntelstunden 20 0 = 220 ∧ angerechneteZehntelstunden 0 22 = 220 ∧ angerechneteZehntelstunden 10 11 = 220 := by decide

/-- § 40a Abs 3 Satz 2: Von den 24 Wochenstunden sind 22 Unterricht (220 Zehntel). Ist der Unterrichtsanteil erfüllt?
    @key p40a/abs3/satz2 -/
def unterrichtErfuellt (angerechnetZehntel : Nat) : Bool := decide (220 ≤ angerechnetZehntel)

example : unterrichtErfuellt 220 = true ∧ unterrichtErfuellt 219 = false ∧ unterrichtErfuellt (angerechneteZehntelstunden 20 0) = true := by decide

/-- § 40a Abs 3 Satz 3: Zahl der weiteren Wochenstunden aus den Aufgaben: zwei; während der Induktionsphase ist eine davon auf die
    Aufgaben in der Induktion angerechnet (§ 39 Abs 10).
    @key p40a/abs3/satz3 -/
def weitereAufgabenstunden (inInduktionsphase : Bool) : Nat := if inInduktionsphase then 1 else 2

example : weitereAufgabenstunden false = 2 ∧ weitereAufgabenstunden true = 1 := by decide

/-- § 40a Abs 3 Satz 1: Die Unterrichtsverpflichtung der Vollbeschäftigten: 22 Stunden Unterricht und zwei weitere.
    @key p40a/abs3/satz1 -/
def unterrichtsverpflichtungWochenstunden : Nat := 22 + weitereAufgabenstunden false

example : unterrichtsverpflichtungWochenstunden = 24 := by decide

/-- § 40a Abs 3 Schlussteil: Eine Aufgabe der Anlage 3 darf nicht übertragen werden, wenn eine andere Person an der Schule damit betraut ist,
    ausgenommen die Aufgabe der Z 2.
    @key p40a/abs3/s1 -/
def anlage3AufgabeUebertragbar (andereBetraut aufgabeZ2 : Bool) : Bool := !andereBetraut || aufgabeZ2

example : anlage3AufgabeUebertragbar false false = true ∧ anlage3AufgabeUebertragbar true false = false ∧ anlage3AufgabeUebertragbar true true = true := by
  decide

/-- § 40a Abs 4 Satz 1 und 2: Beratungsstunden je Schuljahr nach der Zahl der beauftragten Wochenstunden aus Z 1 bis 4.
    @key p40a/abs4/satz1 @key p40a/abs4/satz2 -/
def beratungsstunden (beauftragteWochenstunden : Nat) : Nat :=
  if beauftragteWochenstunden = 0 then 72 else if beauftragteWochenstunden = 1 then 36 else 0

example : beratungsstunden 0 = 72 ∧ beratungsstunden 1 = 36 ∧ beratungsstunden 2 = 0 := by decide

/-- § 40a Abs 5: Bei Blockungen darf das Wochenmaß in einzelnen Wochen um bis zu vier Wochenstunden abweichen, wenn der Durchschnitt gewahrt
    bleibt.
    @key p40a/abs5 -/
def wochenAbweichungZulaessig (abweichungWochenstunden : Nat) (durchschnittGewahrt blockungNoetig : Bool) : Bool :=
  blockungNoetig && durchschnittGewahrt && decide (abweichungWochenstunden ≤ 4)

example : wochenAbweichungZulaessig 4 true true = true ∧ wochenAbweichungZulaessig 5 true true = false ∧
    wochenAbweichungZulaessig 4 false true = false ∧ wochenAbweichungZulaessig 4 true false = false := by decide

/-- § 40a Abs 7: Höchstens drei weitere Wochenstunden regelmäßiger Unterricht über 22 hinaus, nur aus wichtigen Gründen (‚kann verhalten‘).
    @key p40a/abs7 -/
def mehrdienstZulaessig (zusatzWochenstunden : Nat) (wichtigeGruende : Wertung) : Wertung :=
  if 3 < zusatzWochenstunden then .nein else wichtigeGruende

/-- Befund: Mehr als drei zusätzliche Wochenstunden dürfen nicht angeordnet werden. -/
theorem vbg_lp_mehrdienst_hoechstens_drei (n : Nat) (g : Wertung) (h : 3 < n) : mehrdienstZulaessig n g = .nein := by
  simp [mehrdienstZulaessig, h]

example : mehrdienstZulaessig 3 .ja = .ja ∧ mehrdienstZulaessig 4 .ja = .nein ∧ mehrdienstZulaessig 3 .offen = .offen ∧ mehrdienstZulaessig 3 .nein = .nein := by
  decide

/-- § 40a Abs 12 Satz 1: Auf Anordnung Fortbildung in der unterrichtsfreien Zeit bis zu 15 Stunden je Schuljahr.
    @key p40a/abs12/satz1 -/
def fortbildungUnterrichtsfreiAnordenbar (stundenImSchuljahr : Nat) : Bool := decide (stundenImSchuljahr ≤ 15)

/-- § 40a Abs 12 Satz 2: Fortbildung darf mit Unterrichtsentfall nur bei wichtigem dienstlichem Interesse verbunden sein.
    @key p40a/abs12/satz2 -/
def unterrichtsentfallZulaessig (wichtigesInteresse : Wertung) : Wertung := wichtigesInteresse.und .offen

example : fortbildungUnterrichtsfreiAnordenbar 15 = true ∧ fortbildungUnterrichtsfreiAnordenbar 16 = false ∧
    unterrichtsentfallZulaessig .nein = .nein ∧ unterrichtsentfallZulaessig .ja = .offen ∧ unterrichtsentfallZulaessig .offen = .offen := by decide

/-- § 40a Abs 18a und 18b, § 43b Abs 9: Werteinheiten (Tausendstel) in Verminderungen der Unterrichtsverpflichtung: je Werteinheit 1,1
    Wochenstunden im Sinne des Abs 3 zweiter Satz und 0,1 im Sinne des dritten Satzes (in Zehntausendstel Wochenstunden).
    @key p40a/abs18a @key p40a/abs18b -/
def werteinheitenVerminderung (werteinheitenTausendstel : Nat) : Nat × Nat := (11 * werteinheitenTausendstel, werteinheitenTausendstel)

example : werteinheitenVerminderung 1000 = (11000, 1000) ∧ werteinheitenVerminderung 10000 = (110000, 10000) := by decide

/-- § 40a Abs 15a: Die Projektarbeit im Schulcluster ist, soweit dafür keine andere Abgeltung oder Berücksichtigung vorgesehen ist, der
    Unterrichtserteilung im zugewiesenen Ausmaß gleichzuhalten, je Werteinheit 1,1 Wochenstunden (Zehntausendstel).
    @key p40a/abs15a -/
def clusterProjektGleichhaltung (betraut andereAbgeltung : Bool) (werteinheitenTausendstel : Nat) : Nat :=
  if betraut && !andereAbgeltung then 11 * werteinheitenTausendstel else 0

example : clusterProjektGleichhaltung true false 1000 = 11000 ∧ clusterProjektGleichhaltung true true 1000 = 0 ∧
    clusterProjektGleichhaltung false false 1000 = 0 := by decide

/-- § 40a Abs 16 Satz 1: Beschäftigungsausmaß der Teilbeschäftigten in Tausendstel Prozent: 4,545 % je Wochenstunde, 5 % je aufgewerteter.
    @key p40a/abs16/satz1 -/
def beschaeftigungsausmass (wochenstunden aufgewerteteStunden : Nat) : Nat := 4545 * wochenstunden + 5000 * aufgewerteteStunden

example : beschaeftigungsausmass 11 0 = 49995 ∧ beschaeftigungsausmass 0 11 = 55000 ∧ beschaeftigungsausmass 2 3 = 24090 := by decide

/-- § 40a Abs 16 Satz 2: Weitere Aufgabenstunden der Teilbeschäftigten: der Anteil der zwei (in Tausendstel Stunden).
    @key p40a/abs16/satz2 -/
def weitereStundenTeilzeit (ausmassZaehler ausmassNenner : Nat) : Nat := 2000 * ausmassZaehler / ausmassNenner

example : weitereStundenTeilzeit 1 2 = 1000 ∧ weitereStundenTeilzeit 3 4 = 1500 ∧ weitereStundenTeilzeit 1 1 = 2000 := by decide

/-- § 40a Abs 16 Satz 3: Beauftragungen mit Aufgaben der Z 1 bis 4 nur ab 50 % Beschäftigungsausmaß (Tausendstel Prozent; das Ausmaß ist Eingabe,
    siehe Spannungen).
    @key p40a/abs16/satz3 -/
def beauftragungTeilzeitZulaessig (ausmassTausendstelProzent : Nat) : Bool := decide (50000 ≤ ausmassTausendstelProzent)

example : beauftragungTeilzeitZulaessig 50000 = true ∧ beauftragungTeilzeitZulaessig 49999 = false := by decide

/-- § 40a Abs 16 Satz 4: Beratungsstunden je Unterrichtsjahr in Tausendstel: 3,273 je Wochenstunde, 3,6 je aufgewerteter.
    @key p40a/abs16/satz4 -/
def beratungTeilzeit (wochenstunden aufgewerteteStunden : Nat) : Nat := 3273 * wochenstunden + 3600 * aufgewerteteStunden

example : beratungTeilzeit 1 0 = 3273 ∧ beratungTeilzeit 0 1 = 3600 ∧ beratungTeilzeit 22 0 = 72006 ∧ beratungTeilzeit 0 2 = 7200 := by decide

/-- § 40a Abs 17: Die mit der Schulleitung betraute Person (§ 43a Abs 2 zweiter Satz) bekommt sechs Wochenstunden angerechnet bei bis
    4,999 Vollbeschäftigungsäquivalenten, zwölf ab 5,000 (Äquivalente in Tausendstel).
    @key p40a/abs17/satz1 @key p40a/abs17/z1 @key p40a/abs17/z2 @key p40a/abs17/s1/satz1 -/
def leitungsAnrechnung (vollbeschaeftigungsaequivalente : Nat) : Nat := if vollbeschaeftigungsaequivalente < 5000 then 6 else 12

example : leitungsAnrechnung 4999 = 6 ∧ leitungsAnrechnung 5000 = 12 := by decide

/-- § 40a Abs 18c: Verminderung für die Unterstützung der Cluster-Leitung nach Ende der leitenden Funktion: 100, 70, 50 % des früheren
    Ausmaßes im ersten bis dritten Jahr; danach sagt der Absatz nichts.
    @key p40a/abs18c -/
def nachLeitungVerminderungProzent : Nat → Option Nat
  | 1 => some 100
  | 2 => some 70
  | 3 => some 50
  | _ => none

example : nachLeitungVerminderungProzent 1 = some 100 ∧ nachLeitungVerminderungProzent 2 = some 70 ∧ nachLeitungVerminderungProzent 3 = some 50 ∧
    nachLeitungVerminderungProzent 4 = none ∧ nachLeitungVerminderungProzent 0 = none := by decide

/-- § 40a Abs 18d: Für die Stellvertretung an der Bundes-Berufsschule für Uhrmacher gelten die Bestimmungen des § 9 Abs 1e BLVG sinngemäß.
    Das BLVG ist noch nicht formalisiert; hier nur, für wen es gilt.
    @key p40a/abs18d -/
def paragraph9Abs1eBlvgSinngemaess (uhrmacherKarlstein stellvertretungUndVerwaltung : Bool) : Option Bool :=
  if uhrmacherKarlstein && stellvertretungUndVerwaltung then some true else none

example : paragraph9Abs1eBlvgSinngemaess true true = some true ∧ paragraph9Abs1eBlvgSinngemaess true false = none ∧
    paragraph9Abs1eBlvgSinngemaess false true = none := by decide

/-- Arten der Erziehertätigkeit nach § 40a Abs 19. -/
inductive Erziehertaetigkeit where
  /-- Beschäftigungsstunde in der Woche an einem Werktag. -/
  | stundeWerktag
  /-- Beschäftigungsstunde an Sonn- und Feiertagen. -/
  | stundeSonnFeiertag
  /-- Neunstündiger Nachtdienst zwischen Werktagen. -/
  | nachtdienstWerktag
  /-- Nachtdienst von Sonn- oder Feiertag auf Werktag. -/
  | nachtdienstSonnAufWerktag
  /-- Nachtdienst von Werktag auf Sonn- oder Feiertag. -/
  | nachtdienstWerktagAufSonn
  /-- Nachtdienst zur Gänze am Sonn- oder Feiertag. -/
  | nachtdienstSonnFeiertag
  /-- Je zwei tatsächlich gehaltene Stunden Aufsicht an Tagesschulheimen, Studiersälen u. ä. -/
  | aufsichtZweiStunden
  deriving DecidableEq, Repr

/-- § 40a Abs 19 Z 1 bis 4: Anrechnung auf die Unterrichtsverpflichtung in Hundertstel Wochenstunden.
    @key p40a/abs19/satz2 @key p40a/abs19/z1 @key p40a/abs19/z2 @key p40a/abs19/z3/satz1 @key p40a/abs19/z3/lita
    @key p40a/abs19/z3/litb @key p40a/abs19/z3/litc @key p40a/abs19/s1 @key p40a/abs19/z4 -/
def erzieherAnrechnung : Erziehertaetigkeit → Nat
  | .stundeWerktag => 60
  | .stundeSonnFeiertag => 90
  | .nachtdienstWerktag => 270
  | .nachtdienstSonnAufWerktag => 315
  | .nachtdienstWerktagAufSonn => 360
  | .nachtdienstSonnFeiertag => 405
  | .aufsichtZweiStunden => 126

example : erzieherAnrechnung .stundeWerktag = 60 ∧ erzieherAnrechnung .stundeSonnFeiertag = 90 ∧ erzieherAnrechnung .nachtdienstWerktag = 270 ∧
    erzieherAnrechnung .nachtdienstSonnAufWerktag = 315 ∧ erzieherAnrechnung .nachtdienstWerktagAufSonn = 360 ∧
    erzieherAnrechnung .nachtdienstSonnFeiertag = 405 ∧ erzieherAnrechnung .aufsichtZweiStunden = 126 := by decide

/-- § 40a Abs 19 Satz 1: Erziehertätigkeit nur aus zwingenden organisatorischen Gründen und höchstens bis zum halben Ausmaß der
    Unterrichtsverpflichtung (angerechnete Hundertstel Wochenstunden, halb = 12 von 24); Nachtdienst nur ausnahmsweise und wenn keine
    Erzieherin verfügbar ist.
    @key p40a/abs19/satz1 -/
def erzieherHeranziehungZulaessig (zwingend : Bool) (angerechnetHundertstel : Nat) (nachtdienst ausnahmsweise keineErzieherin : Bool) : Bool :=
  zwingend && decide (angerechnetHundertstel ≤ 1200) && (!nachtdienst || (ausnahmsweise && keineErzieherin))

example : erzieherHeranziehungZulaessig true 1200 false false false = true ∧ erzieherHeranziehungZulaessig true 1201 false false false = false ∧
    erzieherHeranziehungZulaessig false 100 false false false = false ∧ erzieherHeranziehungZulaessig true 100 true true false = false ∧
    erzieherHeranziehungZulaessig true 100 true true true = true ∧ erzieherHeranziehungZulaessig true 100 true false true = false := by decide

/-! ## Administration an höheren und mittleren Schulen (§ 40b)

@nicht-modelliert p40b/abs2/satz1: Einleitung der Staffel, gerechnet in den Z 1 bis 6
@nicht-modelliert p40b/abs3: Organisationsplan, Pflicht ohne Zahl
@nicht-modelliert p40b/abs5: teilweises Absehen von der Betrauung, Ermessen
@nicht-modelliert p40b/abs2/s1/satz3: Fortsetzung des Satz 2 (Wochenstunde)
-/

/-- § 40b Abs 1 Satz 1: Muss die Schulleitung eine Vertragslehrperson zur Vertretung und Verwaltung betrauen? An höheren oder selbständig
    geführten mittleren Schulen ohne Abteilungsvorstehung und an Bildungsanstalten für Elementarpädagogik und Sozialpädagogik.
    @key p40b/abs1/satz1 -/
def administrationZuBetrauen (hoehereOderSelbstaendigeMittlere abteilungsvorstehung bildungsanstaltElementarOderSozial : Bool) : Bool :=
  (hoehereOderSelbstaendigeMittlere && !abteilungsvorstehung) || bildungsanstaltElementarOderSozial

example : administrationZuBetrauen true false false = true ∧ administrationZuBetrauen true true false = false ∧
    administrationZuBetrauen false true true = true ∧ administrationZuBetrauen false false false = false := by decide

/-- § 40b Abs 2 Z 1 bis 6: Verminderung der Unterrichtsverpflichtung in Summe je Standort, Tausendstel Wochenstunden, nach den
    Vollbeschäftigungsäquivalenten (Tausendstel). Bei mehreren Schulen zählt die Gesamtzahl (Schlussteil Satz 1).
    @key p40b/abs2/z1 @key p40b/abs2/z2 @key p40b/abs2/z3 @key p40b/abs2/z4 @key p40b/abs2/z5 @key p40b/abs2/z6 @key p40b/abs2/s1/satz1 -/
def administrationVerminderung (vbae : Nat) : Nat :=
  if vbae < 10000 then 1155 else if vbae < 40000 then 12000 else if vbae < 60000 then 18000 else if vbae < 80000 then 22000
  else if vbae < 100000 then 28000 else 34000

example : administrationVerminderung 9999 = 1155 ∧ administrationVerminderung 10000 = 12000 ∧ administrationVerminderung 39999 = 12000 ∧
    administrationVerminderung 40000 = 18000 ∧ administrationVerminderung 59999 = 18000 ∧ administrationVerminderung 60000 = 22000 ∧
    administrationVerminderung 79999 = 22000 ∧ administrationVerminderung 80000 = 28000 ∧ administrationVerminderung 99999 = 28000 ∧
    administrationVerminderung 100000 = 34000 := by decide

/-- § 40b Abs 1 Satz 2: Zahl der weiteren Personen, die die Schulleitung zur Verwaltung betrauen kann (höchstens): eine im Fall der Z 2,
    bis zu drei in den Fällen der Z 3 bis 6.
    @key p40b/abs1/satz2 -/
def weitereVerwaltungspersonen (vbae : Nat) : Nat := if vbae < 10000 then 0 else if vbae < 40000 then 1 else 3

example : weitereVerwaltungspersonen 9999 = 0 ∧ weitereVerwaltungspersonen 10000 = 1 ∧ weitereVerwaltungspersonen 39999 = 1 ∧
    weitereVerwaltungspersonen 40000 = 3 := by decide

/-- § 40b Abs 2 Schlussteil Satz 2 und 3: Wer 22 Wochenstunden zur Administration eingerechnet bekommt, muss die 23. und 24. Wochenstunde
    nicht erbringen.
    @key p40b/abs2/s1/satz2 -/
def restlicheAufgabenstunden (eingerechnet : Nat) : Nat := if 22 ≤ eingerechnet then 0 else 2

example : restlicheAufgabenstunden 22 = 0 ∧ restlicheAufgabenstunden 21 = 2 := by decide

/-- § 40b Abs 4: Bei Betrauung einer nicht dem Schema pd zugeordneten Lehrperson entspricht eine Wochenstunde nach § 9 Abs 1 BLVG für
    Vertragslehrpersonen 1,155 Wochenstunden (Tausendstel).
    @key p40b/abs4 -/
def blvgStundenInPdStunden (blvgWochenstunden : Nat) : Nat := 1155 * blvgWochenstunden

example : blvgStundenInPdStunden 1 = 1155 ∧ blvgStundenInPdStunden 12 = 13860 := by decide

/-! ## Verwendung, Dienstzuteilung, Mitverwendung (§ 41)

@nicht-modelliert p41/abs3: Begriffsregel zur anderen Dienststelle (§ 6a), keine eigene Folge
@nicht-modelliert p41/abs4a/satz3: Ende einer Schulleitungsfunktion mit der Versetzung, Rechtsfolge ohne Bedingung
@nicht-modelliert p41/abs4a/satz4: Nichtanwendung des Abs 5
@nicht-modelliert p41/abs4b: vorläufige Betrauung mit dem Schulqualitätsmanagement, Ermessen (§ 48r, Paket 6)
@nicht-modelliert p41/abs4c: Betrauung mit der Fachinspektion nach Ausschreibung, Zuständigkeit
@nicht-modelliert p41/abs4d: Betrauung durch Kirchen und Religionsgesellschaften
@nicht-modelliert p41/abs5: Anwendung der Regeln der Dienststelle, Verweis ohne eigene Bedingung
-/

/-- § 41 Abs 1: Voraussetzung für den Einsatz in allgemeinbildenden Gegenständen der Sekundarstufe 2 ist der Abschluss des Masterstudiums
    (§ 38 Abs 2 Z 2) oder einer Hochschulbildung nach § 38 Abs 3 Z 1 oder 3a Z 1. Notwendig, nicht allein ausreichend; für andere Gegenstände
    sagt Abs 1 nichts.
    @key p41/abs1 -/
def einsatzSekundarstufe2 (allgemeinbildend masterOderHochschulbildung : Bool) : Wertung :=
  if allgemeinbildend && !masterOderHochschulbildung then .nein else .offen

example : einsatzSekundarstufe2 true true = .offen ∧ einsatzSekundarstufe2 true false = .nein ∧ einsatzSekundarstufe2 false true = .offen := by decide

/-- § 41 Abs 2: Unterricht ohne Lehrbefähigung vorübergehend aus wichtigen dienstlichen Gründen; über ein Semester nur mit Zustimmung.
    @key p41/abs2 -/
def fachfremderUnterricht (voruebergehend : Bool) (wichtigeGruende : Wertung) (laengerAlsEinSemester zustimmung : Bool) : Wertung :=
  if !voruebergehend || (laengerAlsEinSemester && !zustimmung) then .nein else wichtigeGruende

/-- Befund: Länger als ein Semester fachfremd nur mit Zustimmung. -/
theorem vbg_lp_fachfremd_laenger_als_semester (v : Bool) (g : Wertung) : fachfremderUnterricht v g true false = .nein := by
  cases v <;> rfl

example : fachfremderUnterricht true .ja false false = .ja ∧ fachfremderUnterricht true .ja true true = .ja ∧ fachfremderUnterricht false .ja false true = .nein ∧
    fachfremderUnterricht true .offen true true = .offen ∧ fachfremderUnterricht true .nein false false = .nein := by decide

/-- § 41 Abs 4: Mitverwendung an einer anderen Schule oder Pädagogischen Hochschule aus wichtigen dienstlichen Gründen im Auftrag der
    Personalstelle; über ein Schuljahr nur mit Zustimmung.
    @key p41/abs4 -/
def mitverwendungZulaessig (wichtigeGruende : Wertung) (auftragPersonalstelle laengerAlsEinSchuljahr zustimmung : Bool) : Wertung :=
  if !auftragPersonalstelle || (laengerAlsEinSchuljahr && !zustimmung) then .nein else wichtigeGruende

example : mitverwendungZulaessig .ja true false false = .ja ∧ mitverwendungZulaessig .ja true true false = .nein ∧ mitverwendungZulaessig .ja true true true = .ja ∧
    mitverwendungZulaessig .ja false false true = .nein ∧ mitverwendungZulaessig .offen true false false = .offen := by decide

/-- § 41 Abs 4a Satz 1, 2 und 5: Versetzung an die Bildungsdirektion zur Koordination der Inklusiv- und Sonderpädagogik: mit Zustimmung und
    nach Ausschreibung; eine Vorbereitungszeit außerhalb des Unterrichtsjahres bis zu drei Wochen ist zulässig.
    @key p41/abs4a/satz1 @key p41/abs4a/satz2 @key p41/abs4a/satz5 -/
def versetzungInklusivKoordination (zustimmung ausgeschrieben : Bool) (vorbereitungWochen : Nat) : Bool :=
  zustimmung && ausgeschrieben && decide (vorbereitungWochen ≤ 3)

example : versetzungInklusivKoordination true true 3 = true ∧ versetzungInklusivKoordination true true 4 = false ∧
    versetzungInklusivKoordination false true 0 = false ∧ versetzungInklusivKoordination true false 0 = false := by decide

/-! ## Geheimhaltung, Meldepflichten, Nebenbeschäftigung (§ 41a) -/

/-- § 41a Abs 1: An Privatschulen zugewiesene Lehrpersonen schweigen auch über Tatsachen im Interesse der Privatschule; Meldungen nach BAK-G
    und Hinweisgeberschutzgesetz verletzen das nicht (gleicher Wortlaut wie § 214 BDG, `BDG.LehrerDienst.verletztSchweigepflicht`).
    @key p41a/abs1/satz1 @key p41a/abs1/satz2 -/
def verletztSchweigepflicht (privatschulInteresse : Bool) (weg : BDG.LehrerDienst.Meldeweg) : Wertung :=
  BDG.LehrerDienst.verletztSchweigepflicht privatschulInteresse weg

example : verletztSchweigepflicht true .geschuetzt = .nein ∧ verletztSchweigepflicht true .sonstiger = .ja ∧ verletztSchweigepflicht false .sonstiger = .offen := by
  decide

/-- § 41a Abs 2 Satz 1 und 2: Erreichbarkeit: Lehrpersonen in den Hauptferien, die Schulleitung auch in Weihnachts-, Semester- und
    Osterferien. Für andere Zeiten sagt der Absatz nichts.
    @key p41a/abs2/satz1 @key p41a/abs2/satz2 -/
def erreichbarkeitVorsorgen (leitung : Bool) : BDG.LehrerDienst.Ferien → Bool
  | .haupt => true
  | .weihnacht | .semester | .ostern => leitung
  | _ => false

example : erreichbarkeitVorsorgen false .haupt = true ∧ erreichbarkeitVorsorgen false .ostern = false ∧ erreichbarkeitVorsorgen true .ostern = true ∧
    erreichbarkeitVorsorgen true .weihnacht = true ∧ erreichbarkeitVorsorgen true .semester = true ∧ erreichbarkeitVorsorgen true .sonstige = false := by decide

/-- § 41a Abs 2 Satz 3: Wer gerechtfertigt abwesend ist, meldet die Aufenthaltnahme außerhalb des Wohnsitzes der Dienststelle.
    @key p41a/abs2/satz3 -/
def aufenthaltZuMelden (gerechtfertigtAbwesend ausserhalbDesWohnsitzes : Bool) : Bool := gerechtfertigtAbwesend && ausserhalbDesWohnsitzes

example : aufenthaltZuMelden true true = true ∧ aufenthaltZuMelden true false = false ∧ aufenthaltZuMelden false true = false := by decide

/-- § 41a Abs 3: Vorherige Genehmigung für Privatschulbetrieb, Privatunterricht eigener Schülerinnen und Kost und Quartier (gleicher Wortlaut wie
    § 216 BDG, `BDG.LehrerDienst.genehmigungVorherNoetig`).
    @key p41a/abs3 -/
def genehmigungVorherNoetig (t : BDG.LehrerDienst.Privattaetigkeit) : Wertung := BDG.LehrerDienst.genehmigungVorherNoetig t

example : genehmigungVorherNoetig .kostUndQuartier = .ja ∧ genehmigungVorherNoetig .andere = .offen := by decide

/-! ## Sabbatical (§ 42)

@nicht-modelliert p42/t1/satz1: Einleitung der Abweichungen zu den §§ 20a und 20b
@nicht-modelliert p42/z1/satz2: Definition des Schuljahrs (1. September bis 31. August), Annahme der Eingabe in Schuljahren
-/

/-- § 42 Z 1 mit § 20a: Sabbatical nur in vollen Schuljahren; die Freistellung höchstens zwölf Monate ist genau eines. Der Rest nach
    `VBG.Dienstzeit.sabbatical`.
    @key p42/z1/satz1 -/
def sabbatical (freistellungSchuljahre rahmenSchuljahre : Nat) (s : Dienstzeit.Sabbatical) : AustrianLawLean.BDG.Teilzeit.Antragsfolge :=
  if freistellungSchuljahre ≠ 1 then .ausgeschlossen
  else Dienstzeit.sabbatical { s with freistellungMonate := 12, rahmenJahre := rahmenSchuljahre }

example : sabbatical 1 3 Dienstzeit.sabbaticalMuster = .moeglich ∧ sabbatical 2 3 Dienstzeit.sabbaticalMuster = .ausgeschlossen ∧
    sabbatical 1 6 Dienstzeit.sabbaticalMuster = .ausgeschlossen ∧ sabbatical 0 3 Dienstzeit.sabbaticalMuster = .ausgeschlossen := by decide +kernel

/-- § 42 Z 1a: Endet das Dienstverhältnis im letzten Schuljahr der Rahmenzeit und liegen die Voraussetzungen für eine Pension wegen Erreichens
    des gesetzlichen Pensionsalters nach dem ASVG vor, kann die Rahmenzeit samt Freistellung bis 31. Dezember erstreckt werden; Freistellung
    dann vom 1. September bis zum Ende des Dienstverhältnisses.
    @key p42/z1a/satz1 @key p42/z1a/satz2 -/
def rahmenzeitBeiPension (ende : Datum) (imLetztenSchuljahr pensionsalterErfuellt erstreckt : Bool) : Option Datum :=
  if imLetztenSchuljahr && pensionsalterErfuellt then some (if erstreckt then ⟨ende.jahr, 12, 31⟩ else ende) else none

example : rahmenzeitBeiPension ⟨2030, 11, 30⟩ true true true = some ⟨2030, 12, 31⟩ ∧ rahmenzeitBeiPension ⟨2030, 11, 30⟩ true true false = some ⟨2030, 11, 30⟩ ∧
    rahmenzeitBeiPension ⟨2030, 11, 30⟩ false true true = none ∧ rahmenzeitBeiPension ⟨2030, 11, 30⟩ true false true = none := by decide

/-- § 42 Z 2 und 3: Dienstzulagen nach §§ 46a bis 46c werden nicht aliquotiert und gebühren während der Freistellung nicht (Cent).
    @key p42/z2 @key p42/z3 -/
def zulageImSabbatical (waehrendFreistellung : Bool) (zulageCent : Nat) : Nat := if waehrendFreistellung then 0 else zulageCent

example : zulageImSabbatical true 22540 = 0 ∧ zulageImSabbatical false 22540 = 22540 := by decide

/-! ## Ferien und Urlaub (§ 42a)

@nicht-modelliert p42a/abs1: Verdrängung der §§ 27 bis 28c, Rangregel
@nicht-modelliert p42a/abs6/satz1: Einleitung der Abweichungen
@nicht-modelliert p42a/abs6/z2/satz1: Einleitung
@nicht-modelliert p42a/abs6/z4: ‚Schuljahr‘ statt ‚Kalenderjahr‘ bei § 29f Abs 6, Zeitraumregel ohne Zahl
@nicht-modelliert p42a/abs6/z5: Nichtanwendung des § 29f Abs 7 und 8
@nicht-modelliert p42a/abs7: Gleichhaltung von Auslandsverwendungen mit § 29c Abs 4 (Paket 3)
@nicht-modelliert p42a/abs8: Urlaubsersatzleistung nach § 13e GehG mit Regelpensionsalter; das Gehaltsgesetz ist noch nicht formalisiert
@nicht-modelliert p42a/abs9/satz1: Einleitung
@nicht-modelliert p42a/abs9/z4: Ausschluss weiterer Ermäßigung, Negativregel ohne Zahl
@nicht-modelliert p42a/abs9/z5: Entfall der Festlegung nach § 29g Abs 5, Formfrage
-/

/-- § 42a Abs 2: Urlaubsanspruch während der Hauptferien, wenn für dringende Amtsgeschäfte vorgesorgt ist und keine besonderen dienstlichen
    Rücksichten die Anwesenheit erfordern.
    @key p42a/abs2 -/
def urlaubInHauptferien (vorgesorgt ruecksichtenErfordern : Bool) : Bool := vorgesorgt && !ruecksichtenErfordern

example : urlaubInHauptferien true false = true ∧ urlaubInHauptferien true true = false ∧ urlaubInHauptferien false false = false := by decide

/-- § 42a Abs 2: Der Urlaub endet mit dem Montag vor Beginn des folgenden Schuljahres (der letzte Montag vor dem Beginn; `wochentag` 0 =
    Montag, siehe `Grundlagen.Datum`). Beginnt das Schuljahr an einem Montag, ist es der Montag davor.
    @key p42a/abs2 -/
def urlaubsEnde (schuljahresbeginn : Datum) : Datum :=
  Datum.ofTag (schuljahresbeginn.toTag - (if schuljahresbeginn.wochentag = 0 then 7 else schuljahresbeginn.wochentag))

example : urlaubsEnde ⟨2027, 9, 6⟩ = ⟨2027, 8, 30⟩ ∧ urlaubsEnde ⟨2027, 9, 9⟩ = ⟨2027, 9, 6⟩ ∧ urlaubsEnde ⟨2027, 9, 5⟩ = ⟨2027, 8, 30⟩ := by decide +kernel

/-- § 42a Abs 3: In den sonstigen Ferien Entfernung vom Dienstort gegen Meldung, wenn keine besonderen dienstlichen Verhältnisse die
    Anwesenheit erfordern (gleicher Wortlaut wie § 219 Abs 2 BDG).
    @key p42a/abs3 -/
def entfernenInSonstigenFerien (gemeldet anwesenheitErforderlich : Bool) : Bool :=
  BDG.LehrerDienst.entfernenInSonstigenFerien gemeldet anwesenheitErforderlich

example : entfernenInSonstigenFerien true false = true ∧ entfernenInSonstigenFerien false false = false ∧ entfernenInSonstigenFerien true true = false := by
  decide

/-- § 42a Abs 4 und 5: Rückberufung aus dem Ferienurlaub aus wichtigen dienstlichen Gründen; Ersatz der unvermeidlichen Mehrauslagen (auch für
    nahe Angehörige im gemeinsamen Haushalt, denen die Fortsetzung ohne die Lehrperson nicht zumutbar ist), soweit nicht schon nach § 15
    Reisegebührenvorschrift zu ersetzen (Cent).
    @key p42a/abs4/satz1 @key p42a/abs4/satz2 @key p42a/abs5/satz1 @key p42a/abs5/satz2 -/
def mehrauslagenErsatz (zurueckberufen : Bool) (eigene angehoerige nachRgv : Nat) (haushalt fortsetzungUnzumutbar : Bool) : Nat :=
  if !zurueckberufen then 0
  else (eigene + (if haushalt && fortsetzungUnzumutbar then angehoerige else 0)) - nachRgv

example : mehrauslagenErsatz true 1000 500 0 true true = 1500 ∧ mehrauslagenErsatz true 1000 500 300 true false = 700 ∧
    mehrauslagenErsatz true 1000 500 300 false true = 700 ∧ mehrauslagenErsatz false 1000 500 0 true true = 0 := by decide

/-- § 42a Abs 6 Z 1 bis 3: Pflegefreistellung in vollen Unterrichtsstunden, je Schuljahr höchstens 24 Wochenstunden je Topf (§ 29f Abs 1
    und Abs 4), bei Teilzeit oder Überschreitung im Verhältnis `zaehler / nenner`.
    @key p42a/abs6/z1 @key p42a/abs6/z2/lita @key p42a/abs6/z2/litb @key p42a/abs6/z2/s1 @key p42a/abs6/z3/satz1 @key p42a/abs6/z3/satz2 -/
def pflegeEingehalten (unterrichtsstunden zaehler nenner : Nat) : Bool := decide (unterrichtsstunden * nenner ≤ 24 * zaehler)

/-- Befund: Bei voller Verpflichtung sind je Topf höchstens 24 Unterrichtsstunden Pflegefreistellung im Schuljahr möglich. -/
theorem vbg_lp_pflege_hoechstens_24 (u : Nat) (h : pflegeEingehalten u 1 1 = true) : u ≤ 24 := by
  simp [pflegeEingehalten] at h
  omega

example : pflegeEingehalten 24 1 1 = true ∧ pflegeEingehalten 25 1 1 = false ∧ pflegeEingehalten 12 1 2 = true ∧ pflegeEingehalten 13 1 2 = false ∧
    pflegeEingehalten 27 9 8 = true ∧ pflegeEingehalten 28 9 8 = false := by decide

/-- § 42a Abs 9 Z 1 bis 3 und Abs 10: Gemeindemandat. Freie Zeit höchstens 36 Unterrichtsstunden je Schuljahr (Bürgermeisterin 72),
    Soll-Monatsdurchschnitt vier (acht); Dienstfreistellung höchstens 90 Stunden je Semester, in einer Woche höchstens die Hälfte des
    Monatsdurchschnitts (soll höchstens 20). Diese Zahlen sind dieselben wie für beamtete Lehrpersonen.
    @key p42a/abs9/z1 @key p42a/abs9/z2 @key p42a/abs9/z3/satz1 @key p42a/abs9/z3/satz2 @key p42a/abs9/z3/satz3 -/
def mandatFreistellungEingehalten (imSemester inDerWoche monatsdurchschnitt : Nat) : Bool :=
  BDG.LehrerDienst.mandatFreistellungEingehalten imSemester inDerWoche monatsdurchschnitt

def mandatFreieZeitJeSchuljahr (buergermeister : Bool) : Nat := BDG.LehrerDienst.mandatFreieStundenJeSchuljahr buergermeister

example : mandatFreieZeitJeSchuljahr false = 36 ∧ mandatFreieZeitJeSchuljahr true = 72 ∧ mandatFreistellungEingehalten 90 10 20 = true ∧
    mandatFreistellungEingehalten 91 10 20 = false ∧ mandatFreistellungEingehalten 90 11 20 = false := by decide

/-- § 42a Abs 10: § 29g gilt nicht für Leitungsfunktionen nach § 8 Abs 1 BDG und für Klassenlehrpersonen.
    @key p42a/abs10 -/
def mandatsregelAnwendbar (leitungsfunktion klassenlehrperson : Bool) : Bool := !leitungsfunktion && !klassenlehrperson

example : mandatsregelAnwendbar false false = true ∧ mandatsregelAnwendbar true false = false ∧ mandatsregelAnwendbar false true = false := by decide

end AustrianLawLean.VBG.LehrpersonenPflichten
