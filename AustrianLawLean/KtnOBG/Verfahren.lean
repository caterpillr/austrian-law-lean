import AustrianLawLean.KtnOBG.Bewilligung
import AustrianLawLean.Ortsbild.Fristablauf
import AustrianLawLean.Flurverfassung.Fristen
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Kärntner Ortsbildpflegegesetz 1990 (K-OBG): Verordnung, Erstreckung, Beseitigung und Kommission

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000128, abgerufen am 25. Dezember 2026. § 5 (`LKT40009800`), § 7
(`LKT12001609`), § 8 (`LKT12001610`), § 9 (`LKT12001611`), § 10 (`LKT40009803`), § 12 (`LKT12001614`),
§ 14 (`LKT12001616`).

Zitate:
* **§ 5 Abs 2 Satz 2:** „In den Fällen des Abs. 1 lit. h hat die Behörde die Ausführung auch dann zu untersagen, wenn dem
  Vorhaben der Flächenwidmungsplan entgegensteht.“
* **§ 7 Abs 2:** „Der Inhaber der Bewilligung kann vor Ablauf der bewilligten Zeitdauer die Erstreckung der Bewilligung
  beantragen. Liegen die Voraussetzungen für die Erteilung der Bewilligung vor, so ist sie für die begehrte Zeitdauer, höchstens
  aber für fünf Jahre zu erstrecken.“
* **§ 7 Abs 3 Satz 1:** „Die Bewilligung für die Erstreckung darf nur versagt werden, wenn ein Vorhaben nach § 6 Abs 1 eine
  Störung oder eine Verunstaltung des erhaltenswerten Ortsbildes bewirkt oder der Schaffung eines erhaltenswerten Ortsbildes
  abträglich ist.“
* **§ 8 Abs 1:** „Die Gestaltung, das Anbringen und die Änderung einer am Standort der Geschäfts- und Betriebsstätte
  anzubringenden Bezeichnung derselben hat so zu erfolgen, daß das erhaltenswerte Ortsbild weder gestört oder verunstaltet noch
  die Schaffung eines erhaltenswerten Ortsbildes erschwert oder verhindert wird.“
* **§ 8 Abs 3:** „Wurde ein Bescheid nach Abs 2 nicht erlassen, so hat die Behörde das Recht, demjenigen, der zur Anbringung der
  Bezeichnung der Geschäfts- und Betriebsstätte verpflichtet ist, die im Interesse des Schutzes des Ortsbildes erforderlichen
  Änderungen binnen angemessen festzusetzender Frist aufzutragen.“
* **§ 9 Abs 6:** „Die Feststellung, daß keine Untersagungsgründe entgegenstehen (Abs 5), darf die Behörde bei lebenden
  Einfriedungen auch unter der Bedingung aussprechen“.
* **§ 10 Abs 1 Sätze 2 und 3:** „Die Gemeinde hat den Eigentümer des entfernten Gegenstandes oder den sonst Verfügungsberechtigten
  unverzüglich mit Bescheid aufzufordern, diesen zu übernehmen. Dies gilt nicht für Müll, Unrat, Plakate und ähnliche Gegenstände
  mit geringem Sachwert.“
* **§ 10 Abs 2 Satz 2:** „Eine Nichtübernahme eines entfernten Gegenstandes binnen einem Monat nach einer Aufforderung, in der auf
  die Folgen des Verfalls hingewiesen wurde, bewirkt dessen Verfall zugunsten der Gemeinde.“
* **§ 10 Abs 4:** „Die Wiederherstellung obliegt in den Fällen, in denen Maßnahmen abweichend von einer Bewilligung, einer
  Anzeige oder vor Wirksamkeit einer Anzeige durchgeführt wurden, dem Antragsteller oder dessen Rechtsnachfolger, im übrigen in
  erster Linie demjenigen, der die Maßnahme veranlaßt oder gesetzt hat“.
* **§ 12 Abs 2:** „ist beschlußfähig, wenn alle Mitglieder der Kommission (Abs 1 ) anwesend sind. Für die Beschlußfassung
  entscheidet die Stimmenmehrheit; der Vorsitzende stimmt zuletzt ab.“
* **§ 14 Abs 1:** „ungehinderter Zutritt zu den in Betracht kommenden Grundstücken, ausgenommen Wohnungen sowie sonstige zum
  Hauswesen gehörende Räumlichkeiten, nach Vereinbarung eines Zeitpunktes zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 10 Abs 1 Satz 3 („Dies gilt nicht für …“) wird auf die Aufforderung zur Übernahme des Satzes 2 bezogen, nicht auf die
  Entfernung; der Ausschluss ‚ausgenommen letzter Satz‘ in Abs 3 passt dazu.
* § 10 Abs 2 Satz 2: Der Monat läuft ab der Zustellung der Aufforderung; das Ende wird nach § 33 Abs 2 AVG und Art 5 EuFrÜb
  gerechnet (`Grundlagen.Fristende.endeAvgOderArt5`), dazwischen ist die Antwort `offen`.
* § 7 Abs 2: Der Antrag am letzten Tag der Dauer ist ‚vor Ablauf‘; fällt das Ende auf einen freien Tag, ist der nächste Werktag
  `offen`.
* § 8 Abs 3: Aus einem Feststellungsbescheid nach Abs 2 folgt nach dem Wortlaut nicht, dass kein Auftrag ergehen kann; das Modell
  antwortet dann `offen`.

**Frühjahr 2020** (COVID-19-Verwaltungsrechtliches Begleitgesetz, `NOR40222502`, `NOR40222503`): Berührt eine Frist die Zeit
vom 22. März bis 30. April 2020, rechnet das Modell ein frühestes und ein spätestes Ende und antwortet dazwischen `offen`
(**Lesart**, weil nicht feststeht, welche Regel die Frist trifft):
* Erstreckungsantrag (§ 7 Abs 2): verfahrenseinleitender Antrag, § 2 Abs 1 Z 1 (nicht eingerechnet); die bewilligte Dauer ist
  höchstens fünf Jahre (§ 7 Abs 1), ein früherer Beginn wird nicht angenommen.
* Übernahme (§ 10 Abs 2): nach § 1 Abs 1 neu ab 1. Mai 2020, wenn die Frist in einem anhängigen Verfahren läuft.
* Untersagungsfrist (§ 9 Abs 5 über § 5 Abs 2): § 2 Abs 1 Z 2 rechnet die Zeit nicht ein und verlängert Entscheidungsfristen, § 1 Abs 1 lässt sie neu laufen.

## Geltungsbeginn

Wie in `KtnOBG.Bewilligung` (`KtnOBG.Bewilligung.geltungsbeginn`, 1. April 2014, LGBl. Nr. 11/2014). Vor diesem Tag geben alle
Funktionen mit Stichtag `none`; die früheren Fassungen der §§ 5 und 10 sind nicht modelliert. Gelesen: die
Übergangsbestimmungen in Anlage 1 (Fiktionen für Altbestand, die für alte lebende Einfriedungen gilt unbefristet) und Art II LGBl. Nr. 11/2014 (siehe `KtnOBG.Bewilligung`).

## Rechtsprechung

Abgefragt am 25. 12. 2026 (`OrtsbildpflegeG Krnt 1990 §10` bei `Vwgh`, 10 Treffer; `§7`, 1; `§9`, 0; `OrtsbildpflegeG Krnt
1990` bei `Lvwg`, 11 Treffer: zu §§ 5, 9 und 10 das unten genannte Erkenntnis; die übrigen betreffen §§ 2, 4, 6, 11, 12a und 15
und damit andere Module oder die Bauordnung, sie sind hier nicht eingeordnet).

* LVwG Kärnten 11. 12. 2017, KLVwG-411/4/2017, ECLI:AT:LVWGKA:2017:KLVwG.411.4.2017: Wer Baumaterial auf einem Grundstück im
  Ortsbereich lagert, um damit später zu bauen, legt einen Materiallagerplatz im Sinn des § 5 Abs 1 lit h an, auch nur
  vorübergehend; ist die Anzeige durch die Ortsbildschutzverordnung verlangt und unterblieben, wird die Wiederherstellung nach
  § 10 Abs 4 zu Recht aufgetragen. Die Eingabe `ablagerungsplatz` trägt diese Frage; ob eine Lagerung eine Anlage ist,
  entscheidet der Aufrufer.

* VwGH 23. 2. 1993, 92/05/0014, ECLI:AT:VWGH:1993:1992050014.X01: Für § 10 Abs 1 kommt es auf die Bewilligung bestehender
  Werbungen im Zeitpunkt des behördlichen Einschreitens an, nicht auf eine früher einmal bestandene. Das Modell führt darum eine abgelaufene Bewilligung als `Fund.ohneBewilligung`
  (`abgelaufen_ist_ohne_bewilligung`).
* VwGH 6. 7. 2010, 2009/05/0231, ECLI:AT:VWGH:2010:2009050231.X02: Die Entfernung nach § 10 ist ein Akt unmittelbarer
  verwaltungsbehördlicher Befehls- und Zwangsgewalt (kein Modellinhalt: Rechtsschutz).

## Befunde

* **Eine abgelaufene Werbung ist eine Werbung ohne Bewilligung** (`abgelaufen_ist_ohne_bewilligung`).
* **Erstreckt wird nie länger als fünf Jahre** (`erstreckt_hoechstens_fuenf_jahre`).
* **Ohne Hinweis auf den Verfall kein Verfall** (`ohne_hinweis_kein_verfall`).
* **Der Antragsteller haftet für Abweichungen, auch wenn ein anderer sie gesetzt hat** (`abweichung_trifft_antragsteller`).
* **Die Kommission kann mit einem Fehlenden nichts beschließen** (`nicht_alle_anwesend_kein_beschluss`).
* **Fristen aus dem Frühjahr 2020 sind erst nach dem spätesten denkbaren Ende sicher versäumt** (`fruehjahr_2020_verspaetet_erst_nach_spaetestem_ende`, Grenzfall).

## Nicht modelliert

* § 5 Abs 1: welche Maßnahmen die Verordnung des Gemeinderats für anzeigepflichtig erklärt und in welchen Teilen des
  Ortsbereiches (Eingabe `verordnet`); § 5 Abs 3 nur als Eingabe in `KtnOBG.Bewilligung.darfAufstellen`.
* § 9 Abs 2 und 3 im Anzeigeverfahren der Verordnung (vollständige Anzeige, Verbesserung) sind Voraussetzung: `eingang` ist der
  Tag der vollständigen Anzeige.
* § 8 Abs 2 (Form und Verfahren des Feststellungsbescheids) und Abs 4 (Verordnung über Gestaltung der Bezeichnungen).
* § 10 Abs 2 Satz 1 und 3 nur als Kosten- und Haftungsaussage (`kostenpflichtig`, `entschaedigung`); die Höhe der Kosten.
* § 11 (Bestellung der Kommissionsmitglieder, Sitzungsgeld), § 13 (Behörden), § 14 Abs 2 und 3 (Ausweis, Auskunftspflicht;
  letztere nur als Verstoß in `KtnOBG.Strafen`).
* Die Übergangsbestimmungen wie in `KtnOBG.Bewilligung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 8, 9, 10, 12, 14 Kärntner Ortsbildpflegegesetz 1990 | `erstreckt_hoechstens_fuenf_jahre`, `ohne_hinweis_kein_verfall`, `fruehjahr_2020_verspaetet_erst_nach_spaetestem_ende`

namespace AustrianLawLean.KtnOBG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnOBG.Bewilligung (geltend geltungsbeginn)
open AustrianLawLean.Ortsbild.Fristablauf

/-! ## § 5: Anzeigepflicht kraft Verordnung -/

/-- Die Maßnahmen, die der Gemeinderat nach § 5 Abs 1 für anzeigepflichtig erklären kann. -/
inductive Massnahme where
  /-- lit a: Waren vor Geschäftslokalen. -/
  | waren
  /-- lit b: Leergebinde, Kisten, Verpackungsmaterial. -/
  | leergebinde
  /-- lit c: Anstrich von Außenwänden. -/
  | anstrich
  /-- lit d: Transparente. -/
  | transparent
  /-- lit e: Leuchtschriften; die Geschäfts- oder Betriebsstättenbezeichnung ist ausgenommen. -/
  | leuchtschrift (bezeichnung : Bool)
  /-- lit f: Verkaufsautomaten. -/
  | automat
  /-- lit g: Verkleiden von Einfriedungen mit Schilf. -/
  | schilf
  /-- lit h: Ablagerungs- und Lagerplätze. -/
  | ablagerungsplatz
  /-- lit i: Verkaufsstände; ausgenommen im Rahmen von Märkten und marktähnlichen Veranstaltungen. -/
  | verkaufsstand (imMarkt : Bool)
  /-- lit j: Wohnwägen in Vorgärten. -/
  | wohnwagenImVorgarten
  /-- lit k: Ankündigungen und Bemalungen auf Dach- oder Brandwandflächen; ausgenommen die künstlerische Gestaltung bei
  Bemalungen. -/
  | dachOderBrandwand (bemalung kuenstlerisch : Bool)
  /-- lit l: Abdecken von Schaufensterglas; ausgenommen während Auslagengestaltung oder baulicher Veränderungen. -/
  | schaufensterAbdecken (waehrendUmbau : Bool)
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Fällt die Maßnahme unter eine der lit a bis l? -/
def erfasst : Massnahme → Bool
  | .leuchtschrift bezeichnung => !bezeichnung
  | .verkaufsstand imMarkt => !imMarkt
  | .dachOderBrandwand bemalung kuenstlerisch => !(bemalung && kuenstlerisch)
  | .schaufensterAbdecken waehrendUmbau => !waehrendUmbau
  | _ => true

/-- § 5 Abs 1: Anzeigepflichtig ist eine erfasste Maßnahme nur, wenn die Verordnung des Gemeinderats sie für diesen Teil des
Ortsbereiches anzeigepflichtig macht (`verordnet`). `none`: vor `geltungsbeginn`. -/
def anzeigepflichtig (stichtag : Datum) (m : Massnahme) (verordnet : Bool) : Option Bool :=
  geltend stichtag (erfasst m && verordnet)

/-- § 5 Abs 2: Untersagungsgründe im Anzeigeverfahren: die des § 9 Abs 4, bei lit h auch der Widerspruch zum Flächenwidmungsplan.
`none`: vor `geltungsbeginn`. -/
def nachVerordnungZuUntersagen (stichtag : Datum) (m : Massnahme) (stoert verunstaltet abtraeglich widerspruchFlaewi : Wertung) :
    Option Wertung :=
  geltend stichtag <|
    let ortsbild := Wertung.oder stoert (Wertung.oder verunstaltet abtraeglich)
    match m with
    | .ablagerungsplatz => Wertung.oder ortsbild widerspruchFlaewi
    | _ => ortsbild

/-- **§ 5 Abs 2 Satz 2 nur bei lit h:** Außer beim Lagerplatz ändert der Flächenwidmungsplan an der Untersagung nichts. -/
theorem flaechenwidmung_nur_bei_lagerplatz (stichtag : Datum) (m : Massnahme) (s v a f g : Wertung) (h : m ≠ .ablagerungsplatz) :
    nachVerordnungZuUntersagen stichtag m s v a f = nachVerordnungZuUntersagen stichtag m s v a g := by
  unfold nachVerordnungZuUntersagen
  congr 1
  cases m <;> first | rfl | exact absurd rfl h

/-- § 5 Abs 2 Satz 1 mit § 9 Abs 5: Darf am Tag `heute` mit der anzeigepflichtigen Maßnahme begonnen werden? Vier Wochen ab der
vollständigen Anzeige (`eingang`); `untersagtAm`: Tag der Untersagung; `festgestelltAm`: Feststellung der Behörde, dass keine
Untersagungsgründe entgegenstehen. Lag die Frist im Frühjahr 2020, ist ein Ja nach Fristablauf bis zum spätesten verlängerten
Ende `offen`. `none`: nicht anzeigepflichtig nach § 5 Abs 1 oder Anzeige vor `geltungsbeginn`. -/
def nachVerordnungDarfBeginnen (m : Massnahme) (verordnet : Bool) (eingang : Datum) (untersagtAm festgestelltAm : Option Datum)
    (heute : Datum) : Option Wertung :=
  if !(erfasst m && verordnet) then none else
  geltend eingang <|
    let ende := Datum.plusTage eingang 28
    let w := Ortsbild.Anzeige.darfBeginnen ende true untersagtAm festgestelltAm heute
    let spaet := GrundverkehrFrist.spaeter (GrundverkehrFrist.verlaengertEntscheidung eingang ende)
      (Datum.plusTage ⟨2020, 5, 1⟩ 28)
    if w == .ja && GrundverkehrFrist.beruehrt2020 eingang ende && decide (heute.toTag ≤ (Ortsbild.Anzeige.fristende spaet).spaet)
        && !Ortsbild.Anzeige.freigegeben (festgestelltAm.filter (fun d => decide (d.toTag ≤ (Ortsbild.Anzeige.fristende ende).spaet))) heute then
      .offen
    else w

/-! ## § 7 Abs 2 und 3: Erstreckung -/

/-- Ergebnis eines Erstreckungsantrags. -/
inductive Erstreckung where
  | erstreckt (monate : Nat)
  | versagt
  /-- Antrag erst nach Ablauf: keine Erstreckung. -/
  | verspaetet
  | offen
  deriving DecidableEq, Repr

/-- Rechtzeitig vor Ablauf (§ 7 Abs 2) mit dem Frühjahr 2020: Die Dauer begann höchstens fünf Jahre vor `ablauf` (§ 7 Abs 1).
Berührt sie den 22. März bis 30. April 2020, gilt die Zeit nach § 2 Abs 1 Z 1 COVID-19-VwBG nicht mit (spätestes Ende), ohne
dass feststeht, dass die Regel diese Frist trifft (**Lesart**): dazwischen `offen`. -/
def rechtzeitig2020 (ablauf antragAm : Datum) : Wertung :=
  let beginn : Datum := ⟨ablauf.jahr - 5, ablauf.monat, ablauf.tag⟩
  GrundverkehrFrist.offenBis (rechtzeitigMitOderOhneVerschiebung ablauf antragAm)
    (GrundverkehrFrist.beruehrt2020 beginn ablauf)
    (GrundverkehrFrist.endeMitOderOhne (GrundverkehrFrist.verlaengertAntrag beginn ablauf)) antragAm

/-- § 7 Abs 2 und 3: Antrag am Tag `antragAm`, die bewilligte Dauer endet am `ablauf`. Die Erstreckung darf nur versagt werden,
wenn gestört oder verunstaltet oder abträglich; sonst ist für die begehrte Zeit, höchstens fünf Jahre, zu erstrecken. Lag die
Dauer im Frühjahr 2020, ist ein sonst verspäteter Antrag bis zum spätesten verlängerten Ende `offen` (`rechtzeitig2020`).
`none`: Antrag vor `geltungsbeginn`. -/
def erstrecken (antragAm ablauf : Datum) (begehrtMonate : Nat) (stoert verunstaltet abtraeglich : Wertung) :
    Option Erstreckung :=
  geltend antragAm <|
    match rechtzeitig2020 ablauf antragAm with
    | .nein => .verspaetet
    | frist =>
      match Wertung.oder stoert (Wertung.oder verunstaltet abtraeglich), frist with
      | .ja, .ja => .versagt
      | .nein, .ja => .erstreckt (min begehrtMonate 60)
      | _, _ => .offen

/-- **Höchstens fünf Jahre:** Jede Erstreckung dauert höchstens 60 Monate und höchstens so lang wie begehrt. -/
theorem erstreckt_hoechstens_fuenf_jahre (a b : Datum) (m n : Nat) (s v t : Wertung)
    (h : erstrecken a b m s v t = some (.erstreckt n)) : n ≤ 60 ∧ n ≤ m := by
  simp only [erstrecken, geltend] at h
  split at h
  · simp at h
  · have h := Option.some.inj h
    split at h
    · simp at h
    · split at h
      · simp at h
      · injection h with h; omega
      · simp at h

/-! ## § 8: Bezeichnungen der Geschäfts- und Betriebsstätten -/

/-- § 8 Abs 1: Die Bezeichnung entspricht, wenn sie weder stört oder verunstaltet noch die Schaffung erschwert oder verhindert.
`none`: vor `geltungsbeginn`. -/
def bezeichnungEntspricht (stichtag : Datum) (stoert verunstaltet erschwert verhindert : Wertung) : Option Wertung :=
  geltend stichtag (Wertung.nicht (Wertung.oder stoert (Wertung.oder verunstaltet (Wertung.oder erschwert verhindert))))

/-- § 8 Abs 3: Darf die Behörde Änderungen binnen angemessener Frist auftragen? Nur wenn kein Bescheid nach Abs 2 erlassen
wurde und die Änderungen im Interesse des Ortsbildschutzes erforderlich sind; mit Bescheid ist die Lage nicht geregelt
(`offen`, Lesart). `none`: vor `geltungsbeginn`. -/
def aenderungsauftragZulaessig (stichtag : Datum) (bescheidNachAbs2 : Bool) (erforderlich : Wertung) : Option Wertung :=
  geltend stichtag (if bescheidNachAbs2 then .offen else erforderlich)

/-! ## § 9 Abs 3, 6 und 7: Einfriedungen -/

/-- § 9 Abs 2 und 3: Ist die Anzeige vollständig? Sonst Verbesserung nach § 13 Abs 3 AVG, und die Frist des Abs 5 läuft erst ab der
vollständigen Anzeige. `none`: vor `geltungsbeginn`. -/
def anzeigeVollstaendig (stichtag : Datum) (artLageBeschaffenheit hoehe darstellungen : Bool) : Option Bool :=
  geltend stichtag (artLageBeschaffenheit && hoehe && darstellungen)

/-- § 9 Abs 6: Darf die Feststellung unter der Bedingung einer Höchsthöhe ergehen? Bei lebenden Einfriedungen ja; bei anderen sagt
die Bestimmung nichts (`offen`). `none`: vor `geltungsbeginn`. -/
def hoehenbedingungZulaessig (stichtag : Datum) (lebend : Bool) : Option Wertung :=
  geltend stichtag (if lebend then .ja else .offen)

/-- § 9 Abs 7: Hat der Bürgermeister eine Höhe festzulegen? Eine nicht lebende Einfriedung grenzt bereits ab, im räumlichen
Zusammenhang wird eine Hecke angelegt, und ihre Höhe verletzt in weiterer Folge Interessen des Ortsbildschutzes. Die Antwort betrifft nur § 9 Abs 7, nicht Altbestand nach der Anlage. `none`: vor
`geltungsbeginn`. -/
def heckenhoeheFestzulegen (stichtag : Datum) (nichtLebendeAbgrenzung heckeImZusammenhang : Bool) (hoeheVerletzt : Wertung) :
    Option Wertung :=
  geltend stichtag (if nichtLebendeAbgrenzung && heckeImZusammenhang then hoeheVerletzt else .nein)

/-- § 9 Abs 6 und 7: Hält eine Hecke die festgelegte Höhe (in Zentimetern) ein? `none`: vor `geltungsbeginn`. -/
def hoeheEingehalten (stichtag : Datum) (festgelegtCm hoeheCm : Nat) : Option Bool :=
  geltend stichtag (decide (hoeheCm ≤ festgelegtCm))

/-! ## § 10: Beseitigung -/

/-- Was die Gemeinde findet (§ 10 Abs 1 und 3). -/
inductive Fund where
  /-- § 4 Abs 1 lit a: abgelagerte Abfälle. -/
  | abfaelle
  /-- § 4 Abs 1 lit c: widerrechtlich angebrachte Plakate. -/
  | plakat
  /-- § 5 Abs 3: Plakatständer entgegen der Verordnung. -/
  | staenderEntgegenVerordnung
  /-- § 6 Abs 1: ohne Bewilligung durchgeführte Maßnahme, auch nach abgelaufener Bewilligung. -/
  | ohneBewilligung
  /-- Abs 3: abweichend von oder vor Wirksamkeit einer Anzeige: Leergebinde, Transparente, Automaten, Plakatständer (§ 7a). -/
  | gegenAnzeige
  /-- Alles Übrige (Abs 4). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 3: sofort zu entfernen. `none`: vor `geltungsbeginn`. -/
def sofortZuEntfernen (stichtag : Datum) (f : Fund) : Option Bool :=
  geltend stichtag (f != .sonstiges)

/-- § 10 Abs 1 für **bewilligungspflichtige** Werbungen (nicht die nach § 6 Abs 1 Satz 2 ausgenommenen): Eine Bewilligung, die abgelaufen ist oder nie erteilt wurde, ist keine Bewilligung im Zeitpunkt des
Einschreitens (92/05/0014). `ablauf`: letzter Tag der Bewilligung, `none`: nie bewilligt; `einschreiten`: Tag des behördlichen
Einschreitens. -/
def fundWerbung (einschreiten : Datum) (ablauf : Option Datum) : Fund :=
  match ablauf with
  | none => .ohneBewilligung
  | some a => if Datum.lt a einschreiten then .ohneBewilligung else .sonstiges

/-- **Abgelaufen ist wie nie bewilligt** (VwGH 92/05/0014): Am Tag nach dem Ende findet die Gemeinde dasselbe vor wie bei einer nie
bewilligten Werbung. -/
theorem abgelaufen_ist_ohne_bewilligung (e a : Datum) (h : Datum.lt a e = true) :
    fundWerbung e (some a) = fundWerbung e none := by
  simp [fundWerbung, h]

/-- Der Gegenstand, für die Aufforderung zur Übernahme. -/
inductive Gegenstand where
  | muell
  | unrat
  | plakat
  /-- Ein ähnlicher Gegenstand mit geringem Sachwert. -/
  | aehnlichGeringwertig
  | sonstiger
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Sätze 2 und 3, Abs 3: Muss die Gemeinde mit Bescheid zur Übernahme auffordern? Bei Müll, Unrat, Plakaten und
ähnlich Geringwertigem nicht, außer im Fall des Abs 3 (Anzeige), wo der letzte Satz nicht gilt. `none`: vor `geltungsbeginn`. -/
def aufforderungNoetig (stichtag : Datum) (f : Fund) (g : Gegenstand) : Option Bool :=
  geltend stichtag <|
    match f with
    | .sonstiges => false
    | .gegenAnzeige => true
    | _ => g == .sonstiger

/-- § 10 Abs 2 Satz 1: Die Kosten der Entfernung und Aufbewahrung sind dann vom Eigentümer oder Verfügungsberechtigten zu
ersetzen. `none`: vor `geltungsbeginn`. -/
def kostenpflichtig (stichtag : Datum) (f : Fund) : Option Bool :=
  geltend stichtag (f != .sonstiges)

/-- § 10 Abs 2 Satz 3: Kein Anspruch auf Entschädigung für unvermeidbare Schäden; für vermeidbare sagt die Bestimmung nichts
(`offen`). `none`: vor `geltungsbeginn`. -/
def entschaedigung (stichtag : Datum) (unvermeidbar : Wertung) : Option Wertung :=
  geltend stichtag (match unvermeidbar with | .ja => .nein | _ => .offen)

/-- § 10 Abs 2 Satz 2: Ist der entfernte Gegenstand am Tag `heute` zugunsten der Gemeinde verfallen? Aufforderung zugestellt am
`zugestellt`, `mitHinweis`: mit Hinweis auf die Folgen des Verfalls; `uebernommenAm`: Tag der Übernahme. Berührt der Monat die
Zeit vom 22. März bis 30. April 2020, liegt das Ende zwischen dem ungehemmten und dem ab 1. Mai 2020 neu gerechneten
(§ 1 Abs 1 COVID-19-VwBG, **Lesart**): dazwischen `offen`. `none`: Zustellung vor `geltungsbeginn`. -/
def verfallen (zugestellt : Datum) (mitHinweis : Bool) (uebernommenAm : Option Datum) (heute : Datum) : Option Wertung :=
  geltend zugestellt <|
    if mitHinweis then
      versaeumt (Flurverfassung.Fristen.mitCovid2020 zugestellt fun b => endeAvgOderArt5 (Datum.plusMonate b 1)) uebernommenAm heute
    else .nein

/-- **Ohne Hinweis kein Verfall,** gleich wie lang der Gegenstand liegen bleibt (§ 10 Abs 2 Satz 2). -/
theorem ohne_hinweis_kein_verfall (z heute : Datum) (u : Option Datum) (h : ¬ z.toTag < geltungsbeginn.toTag) :
    verfallen z false u heute = some .nein := by
  simp [verfallen, geltend, h]

/-- Wie wurde gegen das Gesetz verstoßen (§ 10 Abs 4)? -/
inductive Verstoss where
  /-- Abweichend von Bewilligung, Anzeige oder vor deren Wirksamkeit. -/
  | abweichung
  /-- Sonst: verboten, ohne Bewilligung, Bedingung nach § 9 Abs 6 oder Anordnung nach § 9 Abs 7 verletzt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wen trifft der Auftrag zur Wiederherstellung? -/
inductive Pflichtiger where
  | antragstellerOderNachfolger
  | veranlasser
  | grundeigentuemerOderVerfuegungsberechtigter
  | offen
  deriving DecidableEq, Repr

/-- § 10 Abs 4: Bei Abweichung der Antragsteller oder dessen Rechtsnachfolger; im Übrigen in erster Linie der Veranlasser, kann er
nicht herangezogen werden, der Grundeigentümer oder Verfügungsberechtigte. `none`: vor `geltungsbeginn`. -/
def wiederherstellungspflichtig (stichtag : Datum) (v : Verstoss) (veranlasserHeranziehbar : Wertung) : Option Pflichtiger :=
  geltend stichtag <|
    match v with
    | .abweichung => .antragstellerOderNachfolger
    | .sonstiger =>
      match veranlasserHeranziehbar with
      | .ja => .veranlasser
      | .nein => .grundeigentuemerOderVerfuegungsberechtigter
      | .offen => .offen

/-- **Bei Abweichung zählt nicht, wer gehandelt hat:** Der Antragsteller (oder Nachfolger) haftet, gleich ob der Veranlasser
heranziehbar ist. -/
theorem abweichung_trifft_antragsteller (stichtag : Datum) (w : Wertung) (h : ¬ stichtag.toTag < geltungsbeginn.toTag) :
    wiederherstellungspflichtig stichtag .abweichung w = some .antragstellerOderNachfolger := by
  simp [wiederherstellungspflichtig, geltend, h]

/-! ## § 12 und § 14: Kommission und Zutritt -/

/-- § 12 Abs 1 und 2: Beschluss der Ortsbildpflegekommission in der Angelegenheit: Vorsitzender, ständiges und das
nichtständige Mitglied der betroffenen Gemeinde sind anwesend, und von den `jaStimmen` und `neinStimmen` überwiegen die
Ja-Stimmen. Die Kommission hat drei stimmberechtigte Mitglieder, eine Enthaltung sieht das Gesetz nicht vor: Ergeben die Stimmen
nicht drei, antwortet das Modell nicht. `none`: vor `geltungsbeginn`, oder die Stimmenzahl passt nicht. -/
def beschlossen (stichtag : Datum) (vorsitzender staendiges gemeindeMitglied : Bool) (jaStimmen neinStimmen : Nat) : Option Bool :=
  (geltend stichtag (if vorsitzender && staendiges && gemeindeMitglied then
      (if jaStimmen + neinStimmen = 3 then some (decide (neinStimmen < jaStimmen)) else none)
    else some false)).join

/-- **Ohne Vollzahl kein Beschluss** (§ 12 Abs 2): Fehlt ein Mitglied, hilft auch Einstimmigkeit nicht. -/
theorem nicht_alle_anwesend_kein_beschluss (stichtag : Datum) (v s g : Bool) (j n : Nat) (h : (v && s && g) = false)
    (ht : ¬ stichtag.toTag < geltungsbeginn.toTag) : beschlossen stichtag v s g j n = some false := by
  unfold beschlossen geltend
  rw [ite_eq_right ht, h]
  rfl

/-- § 14 Abs 1: Müssen die Organe der Gemeinde und der Kommission eingelassen werden? Zu amtlichen Erhebungen oder zu Maßnahmen
nach § 10 Abs 1 und 3, nicht in Wohnungen und Räume des Hauswesens, und nach Vereinbarung eines Zeitpunkts. `none`: vor
`geltungsbeginn`. -/
def zutrittZuGewaehren (stichtag : Datum) (erhebungOderEntfernung wohnraum zeitpunktVereinbart : Bool) : Option Bool :=
  geltend stichtag (erhebungOderEntfernung && !wohnraum && zeitpunktVereinbart)

/-! ## Grenzfälle -/

/-- Beispiele zu § 5: Leuchtschrift als Geschäftsbezeichnung nicht erfasst, sonst nur mit Verordnung; Flächenwidmung zählt nur beim
Lagerplatz. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    anzeigepflichtig t (.leuchtschrift true) true = some false ∧ anzeigepflichtig t (.leuchtschrift false) true = some true ∧
    anzeigepflichtig t .anstrich false = some false ∧ anzeigepflichtig t (.verkaufsstand true) true = some false ∧
    anzeigepflichtig t (.dachOderBrandwand true true) true = some false ∧
    anzeigepflichtig t (.dachOderBrandwand false true) true = some true ∧
    anzeigepflichtig t (.schaufensterAbdecken true) true = some false ∧
    nachVerordnungZuUntersagen t .ablagerungsplatz .nein .nein .nein .ja = some .ja ∧
    nachVerordnungZuUntersagen t .anstrich .nein .nein .nein .ja = some .nein := by decide +kernel

example : nachVerordnungZuUntersagen ⟨2027, 1, 4⟩ .anstrich .nein .nein .nein .ja
    = nachVerordnungZuUntersagen ⟨2027, 1, 4⟩ .anstrich .nein .nein .nein .nein :=
  flaechenwidmung_nur_bei_lagerplatz _ _ _ _ _ _ _ (by decide)

/-- Beispiele zu § 7: Ablauf Samstag, 9. Jänner 2027: Antrag an diesem Tag rechtzeitig, am Montag, 11. Jänner offen, am
Dienstag verspätet; höchstens 60 Monate. -/
example : let a : Datum := ⟨2027, 1, 9⟩
    erstrecken a a 120 .nein .nein .nein = some (.erstreckt 60) ∧
    erstrecken a a 36 .nein .nein .nein = some (.erstreckt 36) ∧
    erstrecken a a 36 .nein .ja .nein = some .versagt ∧ erstrecken a a 36 .offen .nein .nein = some .offen ∧
    erstrecken ⟨2027, 1, 11⟩ a 36 .nein .nein .nein = some .offen ∧
    erstrecken ⟨2027, 1, 12⟩ a 36 .nein .nein .nein = some .verspaetet := by decide +kernel

example : (60 : Nat) ≤ 60 ∧ 60 ≤ 120 :=
  erstreckt_hoechstens_fuenf_jahre ⟨2027, 1, 9⟩ ⟨2027, 1, 9⟩ 120 60 .nein .nein .nein (by decide +kernel)

/-- Beispiele zu §§ 8 und 9. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    bezeichnungEntspricht t .nein .nein .nein .nein = some .ja ∧ bezeichnungEntspricht t .nein .nein .ja .nein = some .nein ∧
    aenderungsauftragZulaessig t false .ja = some .ja ∧ aenderungsauftragZulaessig t true .ja = some .offen ∧
    anzeigeVollstaendig t true true false = some false ∧ anzeigeVollstaendig t true true true = some true ∧
    hoehenbedingungZulaessig t true = some .ja ∧ hoehenbedingungZulaessig t false = some .offen ∧
    heckenhoeheFestzulegen t true true .ja = some .ja ∧ heckenhoeheFestzulegen t false true .ja = some .nein ∧
    heckenhoeheFestzulegen t true false .ja = some .nein ∧
    hoeheEingehalten t 150 150 = some true ∧ hoeheEingehalten t 150 151 = some false := by decide +kernel

/-- Beispiele zu § 10 Abs 1 bis 4. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    sofortZuEntfernen t .plakat = some true ∧ sofortZuEntfernen t .sonstiges = some false ∧
    fundWerbung t (some ⟨2027, 1, 3⟩) = .ohneBewilligung ∧ fundWerbung t (some ⟨2027, 1, 4⟩) = .sonstiges ∧
    fundWerbung t none = .ohneBewilligung ∧
    aufforderungNoetig t .plakat .plakat = some false ∧ aufforderungNoetig t .abfaelle .sonstiger = some true ∧
    aufforderungNoetig t .gegenAnzeige .muell = some true ∧ aufforderungNoetig t .abfaelle .unrat = some false ∧
    kostenpflichtig t .abfaelle = some true ∧ kostenpflichtig t .sonstiges = some false ∧
    entschaedigung t .ja = some .nein ∧ entschaedigung t .nein = some .offen ∧
    wiederherstellungspflichtig t .sonstiger .ja = some .veranlasser ∧
    wiederherstellungspflichtig t .sonstiger .nein = some .grundeigentuemerOderVerfuegungsberechtigter ∧
    wiederherstellungspflichtig t .sonstiger .offen = some .offen := by decide +kernel

/-- § 10 Abs 2: Zustellung am Montag, 4. Jänner 2027, Monatsende Donnerstag, 4. Februar: dann noch nicht, am 5. Februar verfallen;
übernommen am letzten Tag nicht verfallen. -/
example : let z : Datum := ⟨2027, 1, 4⟩
    verfallen z true none ⟨2027, 2, 4⟩ = some .nein ∧ verfallen z true none ⟨2027, 2, 5⟩ = some .ja ∧
    verfallen z true (some ⟨2027, 2, 4⟩) ⟨2027, 3, 1⟩ = some .nein ∧
    verfallen z true (some ⟨2027, 2, 5⟩) ⟨2027, 3, 1⟩ = some .ja ∧
    verfallen z false none ⟨2028, 1, 1⟩ = some .nein := by decide +kernel

example : verfallen ⟨2027, 1, 4⟩ false none ⟨2028, 1, 1⟩ = some .nein :=
  ohne_hinweis_kein_verfall _ _ _ (by decide +kernel)

example : fundWerbung ⟨2027, 1, 4⟩ (some ⟨2025, 1, 4⟩) = fundWerbung ⟨2027, 1, 4⟩ none :=
  abgelaufen_ist_ohne_bewilligung _ _ (by decide +kernel)

example : wiederherstellungspflichtig ⟨2027, 1, 4⟩ .abweichung .nein = some .antragstellerOderNachfolger :=
  abweichung_trifft_antragsteller _ _ (by decide +kernel)

/-- Frühjahr 2020: Ablauf am 1. April: ein Antrag am 20. April ist offen, am 30. Juni verspätet; Aufforderung zur Übernahme am
20. März: am 2. Mai offen, am 3. Juni verfallen. -/
theorem fruehjahr_2020_verspaetet_erst_nach_spaetestem_ende :
    erstrecken ⟨2020, 4, 20⟩ ⟨2020, 4, 1⟩ 36 .nein .nein .nein = some .offen ∧
    erstrecken ⟨2020, 6, 30⟩ ⟨2020, 4, 1⟩ 36 .nein .nein .nein = some .verspaetet ∧
    verfallen ⟨2020, 3, 20⟩ true none ⟨2020, 5, 2⟩ = some .offen ∧
    verfallen ⟨2020, 3, 20⟩ true none ⟨2020, 6, 3⟩ = some .ja ∧
    erstrecken ⟨2027, 1, 12⟩ ⟨2027, 1, 9⟩ 36 .nein .nein .nein = some .verspaetet := by decide +kernel

/-- Untersagungsfrist der anzeigepflichtigen Maßnahme: Anzeige am Montag, 4. Jänner 2027, Frist bis 1. Februar; im März 2020
bleibt ein Ja nach Fristablauf offen. -/
example : nachVerordnungDarfBeginnen .anstrich true ⟨2027, 1, 4⟩ none none ⟨2027, 2, 1⟩ = some .nein ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2027, 1, 4⟩ none none ⟨2027, 2, 2⟩ = some .ja ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2027, 1, 4⟩ (some ⟨2027, 1, 18⟩) none ⟨2027, 3, 1⟩ = some .nein ∧
    nachVerordnungDarfBeginnen .anstrich false ⟨2027, 1, 4⟩ none none ⟨2027, 2, 2⟩ = none ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 3, 10⟩ none none ⟨2020, 4, 20⟩ = some .offen ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 3, 10⟩ none none ⟨2020, 7, 1⟩ = some .ja ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 3, 10⟩ none (some ⟨2020, 3, 20⟩) ⟨2020, 4, 20⟩ = some .ja := by
  decide +kernel

/-- Die Ränder des Frühjahrs 2020: Die Untersagungsfrist zur Anzeige vom 10. März bleibt bis 15. Juni 2020 offen, die zur
Anzeige vom 28. April bis 25. Juni; eine Feststellung am letzten Tag der Frist (7. April) macht die Antwort sicher. Eine Frist
zur Untersagung wird durch eine verspätete Feststellung nach Ablauf nicht zum Ja. -/
example : nachVerordnungDarfBeginnen .anstrich true ⟨2020, 3, 10⟩ none none ⟨2020, 6, 15⟩ = some .offen ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 3, 10⟩ none none ⟨2020, 6, 16⟩ = some .ja ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 4, 28⟩ none none ⟨2020, 6, 25⟩ = some .offen ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 4, 28⟩ none none ⟨2020, 6, 26⟩ = some .ja ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2020, 3, 10⟩ none (some ⟨2020, 4, 7⟩) ⟨2020, 4, 20⟩ = some .ja ∧
    nachVerordnungDarfBeginnen .anstrich true ⟨2027, 1, 4⟩ (some ⟨2027, 1, 18⟩) (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩
      = some .nein := by decide +kernel

/-- Die Dauer begann höchstens fünf Jahre vor dem Ende: Ein Ende am 1. April 2025 berührt das Frühjahr 2020 noch (bis 30. April
offen), eines am 2. Mai 2025 nicht mehr. -/
example : erstrecken ⟨2025, 4, 30⟩ ⟨2025, 4, 1⟩ 12 .nein .nein .nein = some .offen ∧
    erstrecken ⟨2025, 6, 2⟩ ⟨2025, 5, 2⟩ 12 .nein .nein .nein = some .verspaetet := by decide +kernel

/-- § 12 und § 14. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    beschlossen t true true true 2 1 = some true ∧ beschlossen t true true true 1 2 = some false ∧ beschlossen t true true true 5 0 = none ∧
    beschlossen t true true true 1 0 = none ∧
    beschlossen t true true false 2 0 = some false ∧
    zutrittZuGewaehren t true false true = some true ∧ zutrittZuGewaehren t true true true = some false ∧
    zutrittZuGewaehren t true false false = some false := by decide +kernel

example : beschlossen ⟨2027, 1, 4⟩ true true false 3 0 = some false :=
  nicht_alle_anwesend_kein_beschluss _ _ _ _ _ _ (by decide) (by decide +kernel)

/-- Grenztag des Geltungsbeginns: am 31. März 2014 nichts geregelt. -/
theorem ktn_verfahren_vor_geltungsbeginn_keine_antwort :
    anzeigepflichtig ⟨2014, 3, 31⟩ .anstrich true = none ∧ erstrecken ⟨2014, 3, 31⟩ ⟨2014, 4, 30⟩ 12 .nein .nein .nein = none ∧
    verfallen ⟨2014, 3, 31⟩ true none ⟨2014, 6, 1⟩ = none ∧
    wiederherstellungspflichtig ⟨2014, 3, 31⟩ .abweichung .ja = none ∧
    anzeigepflichtig ⟨2014, 4, 1⟩ .anstrich true = some true := by decide +kernel

end AustrianLawLean.KtnOBG.Verfahren
