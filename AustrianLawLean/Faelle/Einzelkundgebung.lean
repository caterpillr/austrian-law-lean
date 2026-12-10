import AustrianLawLean.VersG.Begriff
import AustrianLawLean.VersG.Anzeige
import AustrianLawLean.StVO.Verkehrsfremd
import AustrianLawLean.Faelle.Versammlung

/-!
# Fall 7.13: Die einzelne Protestierende auf der Straße

## Sachverhalt

Frau Berger steht allein auf dem Gehsteig vor dem Rathaus und hält ein Schild mit der Aufschrift „Stoppt
das Bauprojekt“. Sie hat nichts angezeigt. Die Behörde sieht darin eine nicht angezeigte, allgemein
zugängliche Versammlung und verhängt eine Geldstrafe nach § 19 VersG. Frau Berger meint, eine einzelne
Person sei keine Versammlung.

Varianten: (B) Frau Berger kommt mit ihrer Familie, fünf Personen halten handgeschriebene Plakate hoch
und wollen nur ihre Meinung mitteilen (so B706/89). (C) Die fünf wollen mit Passanten diskutieren; die
Anzeige langt 47 Stunden vor Beginn ein, in der Abwandlung 48 Stunden. (D) Frau Berger verteilt allein
politische Flugblätter, einmal auf dem Gehsteig, einmal auf der Fahrbahn. (E) Frau Berger betreibt einen
Informationsstand mit Tisch.

## Was der Fall zeigt

Das Modell trennt zwei Fragen, die im Alltag vermischt werden: die nach der Anzeige nach dem VersG
(`VersG.Anzeige`) und die nach der Bewilligung und Anzeige nach der StVO (`StVO.Verkehrsfremd`). Die
Vorfrage ist der Versammlungsbegriff (`VersG.Begriff`).

* **Hauptfall: Eine Person ist keine Versammlung (`hauptfall_keine_versammlung`,
  `hauptfall_keine_anzeigepflicht`, `hauptfall_erfordernis`):** Die Rechtsprechung definiert die
  Versammlung als „Zusammenkunft mehrerer Menschen“ mit der Absicht gemeinsamen Wirkens. Daraus folgt für
  eine einzelne Person, dass das VersG nicht anwendbar ist, sie also nichts anzeigen muss und nicht nach
  § 19 VersG bestraft werden darf (`einzelperson_nie_nach_paragraph19`, für jede Wertung der
  Mindestzahl und jede Anzeige). Es ist eine Folgerung aus der Definition, keine Entscheidung über die
  einzelne Person: B706/89 betraf fünf Personen, nicht eine. Die Frage der Eingangsfrage („oder ist eine
  Person zu wenig?“) beantwortet das Modell deshalb mit: Eine Person ist nach der Definition zu wenig.
  Auch nach der StVO braucht Frau Berger auf dem Gehsteig im Modell weder Bewilligung noch Anzeige. Das
  stützt sich auf VwGH 92/02/0204, der das Verteilen politischer Flugblätter durch eine einzelne Person
  betraf; für ein Schild ist es **Analogie** (keine Entscheidung gefunden), und es nimmt einen aktuellen Anlass
  und eine nur ganz geringfügige Beeinträchtigung an (Eingaben `aktuellerAnlass`, `geringfuegig`).
* **Variante B: Fünf Personen sind noch keine Versammlung (`variante_b_keine_versammlung`):** Auf die
  Zahl kommt es nicht an, sondern auf das gemeinsame Wirken. Wer nur seine Meinung mitteilt, ohne mit
  anderen etwas zu erörtern oder zu tun, veranstaltet keine Versammlung (B706/89); die Strafe war
  „denkunmöglich“. Das Modell lässt deshalb die Anzeigepflicht entfallen.
* **Variante C: Mit Diskussion wird es eine Versammlung, und die Frist rechnet auf die Minute
  (`variante_c_47_stunden`, `variante_c_48_stunden`, `bruecke_fall_7_2`):** Wer mit Passanten diskutieren
  will, veranstaltet eine allgemein zugängliche Versammlung. Langt die Anzeige 47 Stunden vorher ein, ist
  sie zu spät, und der Veranstalter ist nach § 19 strafbar (bis 720 Euro oder sechs Wochen Arrest); bei
  48 Stunden ist sie rechtzeitig. Die Stunden aus Fall 7.2 und die Minuten aus `VersG.Anzeige` sind
  dieselbe Frist (`bruecke_fall_7_2`). Teilnehmer sind nie wegen der Anzeige strafbar
  (`teilnehmer_nie_strafbar`). Dass die versäumte Anzeige allein weder Untersagung noch Auflösung trägt,
  steht in `VersG.Anzeige` (Spannung) und in Fall 7.2 Variante C.
* **Variante D: Flugblätter auf dem Gehsteig und auf der Fahrbahn (`variante_d_gehsteig`,
  `variante_d_fahrbahn`):** Auf einem drei bis vier Meter breiten Gehsteig verneint VwGH 92/02/0204 die
  Bewilligungspflicht nach § 82 Abs 1 für die einzelne Person, die politische Flugblätter zu einem aktuellen
  Anlass (dort der Golfkrieg 1991) ohne Tisch verteilt, obwohl der Wortlaut sie erfassen würde
  (Spannung in `StVO.Verkehrsfremd`). Auf der Fahrbahn nimmt das Modell die Bewilligung als nötig an (92/02/0204 stellt sie dem Gehsteig nur gegenüber, entschieden ist der Gehsteigfall); ohne sie droht die
  Strafe nach § 99 Abs 3 lit d StVO (bis 726 Euro).
* **Variante E: Der Informationsstand ist keine Versammlung (`variante_e_infostand`):** Dient der Tisch nur
  der Information und der Verteilung von Druckwerken, liegt keine Versammlung vor, und § 82 verlangt die
  Bewilligung.
* **Die Bestrafung als Eingriff in die Meinungsfreiheit (`bestrafung_gehsteig_art10`,
  `bestrafung_fahrbahn_haengt_an_abwaegung`, `bestrafung_gehsteig_art13`):** Wird Frau Berger für die
  Flugblätter auf dem Gehsteig nach § 99 Abs 3 lit d bestraft, fehlt nach der Rechtsprechung schon die
  gesetzliche Grundlage, weil keine Bewilligungspflicht besteht: Das Modell liefert `verletzt` mit
  dem Mangel `keineGesetzlicheGrundlage`, noch vor der Abwägung. Auf der Fahrbahn gibt es die Grundlage,
  und es entscheidet allein die Verhältnismäßigkeit im Einzelfall (VwGH 2013/02/0249; VfGH B970/87
  hatte keine Bedenken gegen die Regelung als solche): bejaht gerechtfertigt, verneint verletzt, **nicht entschieden** (`Wertung.offen`)
  offen. Das Modell nimmt dabei an, dass der Schutzbereich eröffnet ist und die Bestrafung tatsächlich der Sicherheit des Verkehrs dient;
  beides steht im Docstring von `sachverhaltBestrafung`. Art 13 StGG gilt für „Jedermann“ und kommt im Modell
  zum selben Ergebnis.

## Verwendete Normen

RIS, 6. Dezember 2026, CC BY 4.0. Der volle Wortlaut samt Rechtsprechung steht in den Modulen
`VersG/Begriff.lean`, `VersG/Anzeige.lean` und `StVO/Verkehrsfremd.lean`. Hier nur das, was der Fall
unmittelbar trägt:

* **§ 1 VersG** (`NOR12004654`): „Versammlungen sind nach Maßgabe der Bestimmungen dieses Gesetzes
  gestattet.“
* **§ 2 Abs 1 VersG** (`NOR40193087`): „Wer eine Volksversammlung oder überhaupt eine allgemein
  zugängliche Versammlung ohne Beschränkung auf geladene Gäste veranstalten will, muß dies wenigstens
  48 Stunden vor der beabsichtigten Abhaltung unter Angabe des Zweckes, des Ortes und der Zeit der
  Versammlung der Behörde (§ 16) schriftlich anzeigen.“
* **§ 19 VersG** (`NOR40139171`): „Übertretungen dieses Gesetzes sind, insofern darauf das allgemeine
  Strafgesetz keine Anwendung findet, von der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für
  das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, aber von der
  Landespolizeidirektion, mit Arrest bis zu sechs Wochen oder mit Geldstrafe bis zu 720 Euro zu ahnden.“
* **§ 82 Abs 1 Satz 1 StVO** (`NOR12155433`): „Für die Benützung von Straßen einschließlich des darüber
  befindlichen, für die Sicherheit des Straßenverkehrs in Betracht kommenden Luftraumes zu anderen
  Zwecken als zu solchen des Straßenverkehrs, z. B. zu gewerblichen Tätigkeiten und zur Werbung, ist
  unbeschadet sonstiger Rechtsvorschriften eine Bewilligung nach diesem Bundesgesetz erforderlich.“
* **§ 99 Abs 3 lit d StVO** (`NOR40280099`): „wer Straßen ohne Bewilligung zu verkehrsfremden Zwecken
  (X. Abschnitt) benützt, insbesondere ohne Bewilligung eine nach § 82 bewilligungspflichtige Tätigkeit
  oder Herstellung vornimmt“.

Judikatur: VfGH 29. 9. 1989, B706/89; VfGH 30. 11. 1995, B2229/94; VwGH 14. 12. 1988, 88/02/0034;
VwGH 28. 4. 1993, 92/02/0204; VwGH 5. 7. 1996, 95/02/0291; VfGH 12. 3. 1988, B970/87; VwGH 23. 6. 2014, 2013/02/0249 (Zitate samt
Geschäftszahlen in den drei Modulen).

## Nicht modelliert

* Andere Rechtsvorschriften für die Straße und den Gehsteig: § 82 Abs 6 StVO (vorübergehende Untersagung
  durch die Straßenaufsicht), Ortspolizeiliche Verordnungen, SPG (Aufforderung zum Verlassen, Wegweisung),
  Strafgesetze. „Nicht anzeigepflichtig“ heißt nicht „durch nichts einschränkbar“.
* Die Wertung, ob die Zusammenkunft ein gemeinsames Wirken ist (Eingabe `Wirken`, Fall der Wertung des
  Einzelfalles) und wo die Beeinträchtigung des Verkehrs „ganz geringfügig“ ist (Parameter `geringfuegig`).
* Die Abwägung nach Art 10 EMRK selbst (die Wertung `verhaeltnismaessig` ist eine Eingabe von `sachverhaltBestrafung`), Spontanversammlungen (im Modell
  offen, `VersG.Anzeige`) und die Rechtsmittel.
* Die Frage, ob bei Versammlungen auch die Anzeige nach § 86 StVO (drei Tage) fehlt: Sie wird in
  `StVO.Verkehrsfremd` behandelt, hier nicht weiter verfolgt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Einzelkundgebung

open VersG.Begriff VersG.Anzeige StVO.Verkehrsfremd EMRK.Eingriff StGG.Grundrechte

/-- Ein Szenario: was zusammenkommt, was auf der Straße getan wird und was angezeigt wurde. -/
structure Szenario where
  /-- Wer kommt zusammen und mit welchem Ziel (Eingabe für `VersG.Begriff`). -/
  zusammenkunft : Zusammenkunft
  /-- Die Tätigkeit auf der Straße (Eingabe für `StVO.Verkehrsfremd`). -/
  taetigkeit : Taetigkeit
  /-- Die Anzeige nach § 2 Abs 1 VersG, falls eine erstattet wurde. -/
  anzeige : Option Anzeige := none

/-- Einordnung nach dem VersG: Die Zusammenkunft ist allgemein zugänglich (kein Einlass nur für Geladene);
    die Mindestzahl hat den Standard 2. -/
def einordnungVon (w : Wertung) (s : Szenario) : Einordnung :=
  einordnen w s.zusammenkunft ⟨false, false⟩

/-- Anzeigepflicht nach § 2 Abs 1 VersG (keine Ausnahme nach §§ 4 und 5). -/
def pflichtVon (w : Wertung) (s : Szenario) : Pflicht :=
  pflicht (einordnungVon w s) {}

/-- Folge der (fehlenden) Anzeige für die Person in der Rolle `r`, ohne Spontanversammlung und ohne
    ausländische Vertreter. -/
def folgeVon (w : Wertung) (s : Szenario) (r : Rolle) : Folge :=
  anzeigeFolge (pflichtVon w s) s.anzeige false {} r

/-- Erfordernis nach § 82 und § 86 StVO. -/
def erfordernisVon (w : Wertung) (s : Szenario) : Erfordernis :=
  erfordernis (einordnungVon w s) s.taetigkeit

/-- Eine Person mit Schild auf dem Gehsteig, nichts angezeigt (Hauptfall). -/
def hauptfall : Szenario :=
  { zusammenkunft := einzelneMitSchild,
    taetigkeit := { flugblattGehsteig with geeignetMenschenansammlung := false } }

/-- Variante B: fünf Personen mit Plakaten (B706/89), nichts angezeigt. -/
def varianteB : Szenario :=
  { zusammenkunft := b706_89, taetigkeit := { flugblattGehsteig with geeignetMenschenansammlung := false } }

/-- Eine Anzeige mit allen Angaben, die `stunden` Stunden vor dem Beginn einlangt (Beginn: 100 Stunden). -/
def anzeigeVor (stunden : Nat) : Anzeige :=
  { einlangen := (100 - stunden) * 60, beginn := 100 * 60, schriftlich := true, zweckAngegeben := true,
    ortAngegeben := true, zeitAngegeben := true }

/-- Variante C: fünf Personen, die diskutieren wollen; Anzeige 47 Stunden vorher. -/
def varianteC47 : Szenario :=
  { zusammenkunft := fuenfMitDiskussion, taetigkeit := infostand, anzeige := some (anzeigeVor 47) }

/-- Variante C, Abwandlung: 48 Stunden vorher. -/
def varianteC48 : Szenario := { varianteC47 with anzeige := some (anzeigeVor 48) }

/-- Variante D: allein politische Flugblätter auf dem Gehsteig. -/
def varianteDGehsteig : Szenario :=
  { zusammenkunft := einzelneMitSchild, taetigkeit := flugblattGehsteig }

/-- Variante D: allein politische Flugblätter auf der Fahrbahn. -/
def varianteDFahrbahn : Szenario :=
  { zusammenkunft := einzelneMitSchild, taetigkeit := flugblattFahrbahn }

/-- Variante E: allein ein Informationsstand mit Tisch. -/
def varianteE : Szenario :=
  { zusammenkunft := einzelneMitSchild, taetigkeit := infostand }

/-! ### Hauptfall -/

/-- Eine einzelne Person ist keine Versammlung. -/
theorem hauptfall_keine_versammlung :
    einordnungVon {} hauptfall = .keineVersammlung := by decide

/-- Daher keine Anzeigepflicht nach § 2 Abs 1 VersG. -/
theorem hauptfall_keine_anzeigepflicht :
    folgeVon {} hauptfall .veranstalter = .keineAnzeigepflicht := by decide

/-- Und nach der StVO weder Bewilligung noch Anzeige. -/
theorem hauptfall_erfordernis :
    erfordernisVon {} hauptfall = .nichtBewilligungspflichtig := by decide

/-- Für jede Wertung der Mindestzahl und jede Anzeige: Eine einzelne Person kann wegen unterlassener
    Anzeige nicht nach § 19 VersG bestraft werden, in keiner Rolle. -/
theorem einzelperson_nie_nach_paragraph19 (w : Wertung) (s : Szenario)
    (h : s.zusammenkunft.personen ≤ 1) (r : Rolle) :
    folgeVon w s r = .keineAnzeigepflicht := by
  have hv : einordnungVon w s = .keineVersammlung := by
    have := einzelperson_keine_versammlung w s.zusammenkunft h
    simp [einordnungVon, einordnen, this]
  simp [folgeVon, pflichtVon, hv, pflicht, anzeigeFolge]

/-! ### Varianten -/

/-- Variante B: Fünf Personen mit Plakaten sind keine Versammlung, es besteht keine Anzeigepflicht. -/
theorem variante_b_keine_versammlung :
    einordnungVon {} varianteB = .keineVersammlung ∧
    folgeVon {} varianteB .veranstalter = .keineAnzeigepflicht := by decide

/-- Variante C, 47 Stunden: zu spät, der Veranstalter ist nach § 19 strafbar. -/
theorem variante_c_47_stunden :
    einordnungVon {} varianteC47 = .allgemeinZugaenglicheVersammlung ∧
    folgeVon {} varianteC47 .veranstalter = .strafbarNachParagraph19 := by decide

/-- Variante C, 48 Stunden: rechtzeitig und ordnungsgemäß. -/
theorem variante_c_48_stunden :
    folgeVon {} varianteC48 .veranstalter = .ordnungsgemaessAngezeigt := by decide

/-- Ein Teilnehmer ist wegen der verspäteten Anzeige nie strafbar (VwGH Ro 2024/01/0001). -/
theorem teilnehmer_nie_strafbar :
    folgeVon {} varianteC47 .teilnehmer = .nichtStrafbarWegenAnzeige := by decide

/-- Die Brücke zu Fall 7.2: Liegt der Beginn eine ganze Zahl von Stunden nach dem Einlangen, so ist die
    Anzeige genau dann rechtzeitig im Sinn von `VersG.Anzeige`, wenn Fall 7.2 (`angezeigtRechtzeitig`)
    sie als rechtzeitig wertet. -/
theorem bruecke_fall_7_2 (a : Anzeige) (h : Nat) (hb : a.beginn = a.einlangen + 60 * h) :
    rechtzeitig false a = Versammlung.angezeigtRechtzeitig { stundenVorherAngezeigt := h } := by
  simp only [rechtzeitig, fristStunden, Versammlung.angezeigtRechtzeitig]
  have : (a.einlangen + 48 * 60 ≤ a.beginn) ↔ (48 ≤ h) := by omega
  exact decide_eq_decide.mpr this

/-- Variante D, Gehsteig: keine Bewilligung (VwGH 92/02/0204). -/
theorem variante_d_gehsteig :
    erfordernisVon {} varianteDGehsteig = .nichtBewilligungspflichtig := by decide

/-- Variante D, Fahrbahn: Bewilligung nach § 82 nötig, ohne sie droht § 99 Abs 3 lit d. -/
theorem variante_d_fahrbahn :
    erfordernisVon {} varianteDFahrbahn = .bewilligungParagraph82 ∧
    strafdrohung (erfordernisVon {} varianteDFahrbahn) false false true = some strafrahmen82 := by decide

/-- Variante E: Der Informationsstand ist keine Versammlung, § 82 verlangt die Bewilligung. -/
theorem variante_e_infostand :
    einordnungVon {} varianteE = .keineVersammlung ∧
    erfordernisVon {} varianteE = .bewilligungParagraph82 := by decide

/-! ### Die Bestrafung als Eingriff in die Meinungsfreiheit -/

/-- Eingriffsprüfung nach Art 10 EMRK für eine Bestrafung nach § 99 Abs 3 lit d StVO: Die gesetzliche
    Grundlage besteht nur, wenn die Tätigkeit nach der Rechtsprechung bewilligungspflichtig ist. Als Ziel
    nennt die Behörde die Sicherheit des Verkehrs (öffentliche Sicherheit). `abwaegung`: die Bestrafung ist
    verhältnismäßig (Wertung; `offen` heißt nicht entschieden). **Angenommene Wertungen (Sachverhalt des Falls):** Die
    politische Meinungsäußerung fällt in den Schutzbereich des Art 10 Abs 1 EMRK, und die Bestrafung dient tatsächlich der
    Sicherheit des Verkehrs (`zielVerfolgt`); der Fall fragt nach der gesetzlichen Grundlage und der Abwägung. -/
def sachverhaltBestrafung (s : Szenario) (w : VersG.Begriff.Wertung) (abwaegung : Grundlagen.Wertung.Wertung) :
    Sachverhalt Ziel :=
  { schutzbereich := .ja, eingriff := true,
    gesetzlicheGrundlage :=
      Grundlagen.Wertung.Wertung.ofBool (bewilligungspflichtigNachRsp (einordnungVon w s) s.taetigkeit),
    ziel := some .oeffentlicheSicherheit, zielVerfolgt := .ja, verhaeltnismaessig := abwaegung }

/-- Dasselbe für Art 13 StGG (mit den entsprechenden Annahmen; das öffentliche Interesse liegt vor). -/
def sachverhaltBestrafungStGG (s : Szenario) (w : VersG.Begriff.Wertung)
    (abwaegung : Grundlagen.Wertung.Wertung) : Sachverhalt Interesse :=
  { schutzbereich := .ja, eingriff := true,
    gesetzlicheGrundlage :=
      Grundlagen.Wertung.Wertung.ofBool (bewilligungspflichtigNachRsp (einordnungVon w s) s.taetigkeit),
    ziel := some .oeffentlich, zielVerfolgt := .ja, verhaeltnismaessig := abwaegung }

/-- Die Bestrafung der Flugblätter auf dem Gehsteig verletzt Art 10 EMRK schon mangels gesetzlicher
    Grundlage, gleich wie die Abwägung ausfiele (`ja`, `nein` oder noch offen). -/
theorem bestrafung_gehsteig_art10 (abwaegung : Grundlagen.Wertung.Wertung) :
    pruefe art10 (sachverhaltBestrafung varianteDGehsteig {} abwaegung)
      = .verletzt .keineGesetzlicheGrundlage := by
  cases abwaegung <;> decide

/-- Auf der Fahrbahn gibt es die Grundlage; es entscheidet allein die Verhältnismäßigkeit: `ja` rechtfertigt, `nein` verletzt, ist
    sie nicht entschieden, ist das Ergebnis offen. -/
theorem bestrafung_fahrbahn_haengt_an_abwaegung :
    pruefe art10 (sachverhaltBestrafung varianteDFahrbahn {} .ja) = .gerechtfertigt ∧
    pruefe art10 (sachverhaltBestrafung varianteDFahrbahn {} .nein) = .verletzt .unverhaeltnismaessig ∧
    pruefe art10 (sachverhaltBestrafung varianteDFahrbahn {} .offen) = .offen .verhaeltnismaessigkeit := by
  decide

/-- Art 13 StGG gilt für „Jedermann“ und kommt im Modell auf dem Gehsteig zum selben Ergebnis. -/
theorem bestrafung_gehsteig_art13 (staatsbuerger : Bool) (abwaegung : Grundlagen.Wertung.Wertung) :
    art13 staatsbuerger (sachverhaltBestrafungStGG varianteDGehsteig {} abwaegung)
      = .verletzt .keineGesetzlicheGrundlage := by
  cases staatsbuerger <;> cases abwaegung <;> decide

end AustrianLawLean.Faelle.Einzelkundgebung
