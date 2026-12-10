import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.StGG.Grundrechte

/-!
# Fall 7.2: Die untersagte Versammlung

## Sachverhalt

Die Bürgerinitiative „Rettet den Dorfplatz“ zeigt der Bezirkshauptmannschaft eine friedliche
Kundgebung mit 200 Teilnehmern auf dem Hauptplatz an. Die Anzeige langt 72 Stunden vor Beginn ein. Die
Behörde untersagt die Versammlung, weil sie den Verkehr störe und die Anrainer belästige. Eine
Gefährdung der öffentlichen Sicherheit oder ein Zweck gegen die Strafgesetze wird nicht behauptet. Die
Veranstalterin, Frau Aigner, ist österreichische Staatsbürgerin und beschwert sich beim
Landesverwaltungsgericht und dann beim VfGH.

Varianten: (B) Die Behörde stützt sich auf eine konkrete Gefährdung der öffentlichen Sicherheit (zu
erwartende Gewalt), eine Auflage reicht ihr nicht aus. (C) Die Anzeige langte nur 24 Stunden vor Beginn
ein, sonst wie im Hauptfall. (D) Der Veranstalter ist ein Drittstaatsangehöriger.

## Was der Fall zeigt

Die Eingriffsprüfung aus `EMRK/Eingriff.lean` (Schutzbereich, Eingriff, gesetzliche Grundlage,
legitimes Ziel, Verhältnismäßigkeit) trägt hier zwei Grundrechte: Art 11 EMRK („Alle Menschen“) und
Art 12 StGG („Die österreichischen Staatsbürger“, `StGG/Grundrechte.lean`). Das Versammlungsgesetz
1953 liefert nur die gesetzliche Grundlage.

**Wertungen (AGENTS.md 3.2, seit 10. 12. 2026).** Was eine Auslegung oder Abwägung verlangt, ist eine `Wertung` mit der Voreinstellung
`offen`: ob die Versammlung friedlich ist (`friedlich`, Schutzbereich), ob sie die öffentliche Sicherheit oder das öffentliche Wohl
gefährdet (`gefaehrdung`, § 6 Abs 1 VersG), ob die Untersagung das genannte Ziel tatsächlich verfolgt (`zielVerfolgt`) und ob sie
verhältnismäßig ist (`verhaeltnismaessig`). Die Fälle unten entscheiden diese Wertungen ausdrücklich nach dem Sachverhalt (siehe die
Docstrings von `hauptfall`, `varianteB`); lässt man sie offen, ist auch das Ergebnis offen (`offene_wertungen`, `Ergebnis.offen`), nie
„gerechtfertigt“. Ein feststehender Mangel schlägt dabei die offenen Wertungen: Ist die Untersagung unverhältnismäßig, steht die
Verletzung auch bei offener Gefährdung fest. Mit den ausdrücklich gesetzten Wertungen liefern alle Sätze des Falls dasselbe wie vor der Umstellung
(verglichen für alle 3360 Kombinationen der Eingaben mit je fünf Ergebnissen).

* **Hauptfall: Störung allein trägt keine Untersagung (`stoerung_allein_genuegt_nicht`,
  `hauptfall_verletzt`):** § 6 Abs 1 VersG nennt zwei Gründe, nämlich Zweck gegen die Strafgesetze und
  Gefährdung der öffentlichen Sicherheit oder des öffentlichen Wohls. Eine bloße Störung (Verkehr, Lärm)
  ist keiner davon. Fehlt die gesetzliche Grundlage, ist der Eingriff verletzt, noch bevor eine
  Abwägung stattfindet. Das Modell beantwortet damit nur, ob die Behörde einen der Gründe des § 6
  angenommen hat. Ob eine Verkehrsstörung im Einzelfall das „öffentliche Wohl“ gefährdet, ist ein
  unbestimmter Rechtsbegriff und eine Wertung (`gefaehrdung`, hier `nein`).
* **Variante B: Das Ergebnis hängt an der Verhältnismäßigkeit (`variante_b`,
  `haengt_an_verhaeltnismaessigkeit`):** Mit Gesetzesgrundlage und legitimem Ziel (öffentliche
  Sicherheit) entscheidet allein die Abwägung. Der VfGH sagt: „Die Untersagung einer Versammlung ist nur
  zulässig, wenn sie zur Erreichung der in Art11 Abs2 EMRK genannten Ziele zwingend notwendig ist. Sie
  kann stets nur ultima ratio sein.“ Ist ein gelinderes Mittel (Auflage) möglich, ist die Untersagung
  unverhältnismäßig; das ist in der Wertung `verhaeltnismaessig` enthalten.
* **Variante C: Auch die verspätete Anzeige gibt eine Grundlage (`variante_c`):** § 2 Abs 1 verlangt
  die Anzeige wenigstens 48 Stunden vorher. Wer sie versäumt, veranstaltet die Versammlung „gegen die
  Vorschriften dieses Gesetzes“ (§ 13 Abs 1). Die Grundlage liegt vor, aber ob die Untersagung oder
  Auflösung verhältnismäßig ist, ist eine Wertung des Einzelfalles (im Fall wie im Hauptfall mit `nein` angenommen, siehe `variante_c`). VfGH E941/2025 (Leitsatz): „Keine Verletzung im Recht
  auf Versammlungsfreiheit durch Abweisung einer Maßnahmenbeschwerde gegen die Auflösung einer
  unangemeldeten Versammlung gegen eine geplante Autobahn“ im Einzelfall wegen Gefährdung von
  Teilnehmern und Dritten; daraus folgt nicht, dass jede verspätete Anzeige die Untersagung trägt.
* **Variante D: Zwei Grundrechte, zwei Ergebnisse (`variante_d`):** Der Drittstaatsangehörige kann sich
  nicht auf Art 12 StGG berufen (nur Staatsbürger), wohl aber auf Art 11 EMRK.
* **Beide Grundrechte kommen meist zum gleichen Ergebnis (`staatsbuerger_beide_gleich_allgemein`,
  `staatsbuerger_beide_gleich`):** Für eine Staatsbürgerin fällt die Prüfung nach Art 11 EMRK und
  Art 12 StGG im Modell gleich aus, wenn die Behörde kein Ziel oder ein Ziel aus dem Katalog des
  Art 11 Abs 2 EMRK nennt (Analogie: das Modell wendet auf Art 12 StGG dasselbe Schema an). Nennt sie
  ein Ziel außerhalb des Katalogs (etwa den guten Ruf), verletzt das Art 11 EMRK (`kein legitimes
  Ziel`), im Modell aber nicht Art 12 StGG, weil dort jedes genannte Ziel als öffentliches Interesse
  zählt (`artikel_koennen_abweichen`).

**Vorfrage und Nachbarmodule.** Der Fall setzt voraus, dass überhaupt eine Versammlung im Sinn des VersG
vorliegt. Ob das so ist, entscheidet der Versammlungsbegriff der Rechtsprechung (Zusammenkunft mehrerer
Menschen, Absicht gemeinsamen Wirkens): `VersG.Begriff` (`einordnen`, `VersG.Begriff.istVersammlung`); eine einzelne Person
oder mehrere Personen, die nur ihre Meinung mitteilen, sind keine Versammlung, dann gibt es weder Anzeigepflicht
noch Untersagung nach dem VersG (Fall 7.13, `Faelle.Einzelkundgebung`). Die Anzeigefrist rechnet `VersG.Anzeige`
auf die Minute; `Faelle.Einzelkundgebung.bruecke_fall_7_2` zeigt, dass `angezeigtRechtzeitig` (Stunden) und
`VersG.Anzeige.rechtzeitig` (Minuten) bei ganzen Stunden dasselbe sagen. Zu Variante C: Nach VfGH B2229/94
trägt die versäumte Anzeige allein weder Untersagung noch Auflösung, es muss ein Schutzgut des Art 11 Abs 2
EMRK gefährdet sein (Spannung in `VersG.Anzeige`, `nur_anzeigemangel_spannung`). Der Fall liest § 13 Abs 1 nach
dem Wortlaut als gesetzliche Grundlage und lässt alles Weitere in der Wertung `verhaeltnismaessig`; beide Sichten
vertragen sich, weil das Ziel nach Art 11 Abs 2 und die Notwendigkeit dort geprüft werden. Die Straßenbenützung
(Bewilligung nach § 82 StVO, Anzeige nach § 86) liegt in `StVO.Verkehrsfremd`: Für Versammlungen genügt die
Anzeige.

## Verwendete Normen

RIS, 4. Dezember 2026, CC BY 4.0. Der Wortlaut der EMRK-Artikel und StGG-Artikel steht in
`EMRK/Eingriff.lean` (Art 11 `NOR12016942`) und `StGG/Grundrechte.lean` (Art 12 `NOR12000052`).
Versammlungsgesetz 1953 (Gesetzesnummer 10000249):

* **§ 2 Abs 1 VersG** (`NOR40193087`): „Wer eine Volksversammlung oder überhaupt eine allgemein
  zugängliche Versammlung ohne Beschränkung auf geladene Gäste veranstalten will, muß dies wenigstens
  48 Stunden vor der beabsichtigten Abhaltung unter Angabe des Zweckes, des Ortes und der Zeit der
  Versammlung der Behörde (§ 16) schriftlich anzeigen.“
* **§ 6 Abs 1 VersG** (`NOR40193088`): „Versammlungen, deren Zweck den Strafgesetzen zuwiderläuft oder
  deren Abhaltung die öffentliche Sicherheit oder das öffentliche Wohl gefährdet, sind von der Behörde
  zu untersagen.“
* **§ 13 Abs 1 VersG** (`NOR40193089`): „Wenn eine Versammlung gegen die Vorschriften dieses Gesetzes
  veranstaltet wird, so ist sie von der Behörde (§§ 16 Abs. 1 und 17) zu untersagen und nach Umständen
  aufzulösen.“

Judikatur (VfGH, abgefragt mit `ris.py judikatur "EMRK Art11" --gericht Vfgh`): E1446/2025 ua
(ECLI:AT:VFGH:2025:E1446.2025), E118/2025 (ECLI:AT:VFGH:2025:E118.2025, Untersagung bei Gefährdung der
öffentlichen Sicherheit), E941/2025 (ECLI:AT:VFGH:2026:E941.2025).

## Nicht modelliert

* Der Aufbau der Behörden (§ 16 VersG), Anzeige in anderer Form, Auflagen und Auflösung (§ 13 Abs 2),
  § 6 Abs 2 (politische Tätigkeit von Drittstaatsangehörigen), § 7 (Bannmeile), Spontanversammlungen,
  Gegendemonstrationen, Rechtsmittel (Maßnahmenbeschwerde, Beschwerde nach Art 144 B-VG).
* Die Abwägung selbst (die Wertung `verhaeltnismaessig` ist eine Eingabe); die Prognose, ob eine Gefährdung der
  öffentlichen Sicherheit droht (die Wertung `gefaehrdung`); die Frage, ob eine Versammlung „friedlich“
  ist (Schutzbereich, die Wertung `friedlich`) und ob die Untersagung das genannte Ziel tatsächlich verfolgt (`zielVerfolgt`).
  Der Zweck gegen die Strafgesetze (`zweckStrafgesetzwidrig`, Voreinstellung `false`) und das genannte Ziel (`genanntesZiel`, Voreinstellung `none`) sind
  `Bool` bzw. `Option` mit Voreinstellung und **entscheiden still mit**: Wer sie nicht angibt, nimmt „kein strafgesetzwidriger Zweck“ und „kein Ziel genannt“ an, und ist
  `friedlich` entschieden (`ja`), ergibt schon das `verletzt` (ohne genanntes Ziel: `keinLegitimesZiel`). Ob der Zweck strafgesetzwidrig ist, ist eine
  Auslegung und müsste eine Wertung werden (Befund des Reviews vom 10. 12. 2026; Folgearbeit, siehe Issue-Kandidaten im Review).
* Der Fall behandelt die Untersagung vor Beginn. Die Beschränkung während der Versammlung und die
  Auflösung sind ähnlich, hier aber nicht ausgeführt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Versammlung

open EMRK.Eingriff StGG.Grundrechte Grundlagen.Wertung

/-- Die geplante Versammlung. Die Wertungen (`gefaehrdung`, `friedlich`, `zielVerfolgt`, `verhaeltnismaessig`) haben die
    Voreinstellung `Wertung.offen`: Wer sie nicht angibt, entscheidet nichts. -/
structure Versammlung where
  /-- Stunden zwischen dem Einlangen der Anzeige und dem Beginn (§ 2 Abs 1 VersG). -/
  stundenVorherAngezeigt : Nat
  /-- Der Zweck läuft den Strafgesetzen zuwider (§ 6 Abs 1 erster Fall VersG): Tatsache aus dem Sachverhalt. -/
  zweckStrafgesetzwidrig : Bool := false
  /-- Die Abhaltung gefährdet die öffentliche Sicherheit oder das öffentliche Wohl (§ 6 Abs 1
      zweiter Fall VersG): unbestimmter Rechtsbegriff, Wertung. -/
  gefaehrdung : Wertung := .offen
  /-- Die Versammlung stört (Verkehr, Lärm, Belästigung), ohne dass dies eine Gefährdung im Sinn
      von § 6 ist. Dieses Merkmal hat in § 6 VersG keine Entsprechung. -/
  stoerung : Bool := false
  /-- Die Versammlung ist friedlich (Art 11 Abs 1 EMRK): Schutzbereich, Wertung. -/
  friedlich : Wertung := .offen
  /-- Das Ziel, auf das die Behörde die Untersagung stützt. -/
  genanntesZiel : Option Ziel := none
  /-- Dient die Untersagung tatsächlich dem genannten Ziel (legitimes Ziel; bei Art 12 StGG: öffentliches Interesse)? Wertung. -/
  zielVerfolgt : Wertung := .offen
  /-- Die Abwägung: die Untersagung ist zur Erreichung des Ziels zwingend notwendig (ultima ratio).
      Wertung. -/
  verhaeltnismaessig : Wertung := .offen

/-- § 2 Abs 1 VersG: die Anzeige langt wenigstens 48 Stunden vor der Abhaltung ein. -/
def angezeigtRechtzeitig (v : Versammlung) : Bool := decide (48 ≤ v.stundenVorherAngezeigt)

/-- § 6 Abs 1 VersG: Untersagungsgrund (Zweck gegen die Strafgesetze oder Gefährdung); mit offener Gefährdung nur dann entschieden,
    wenn der Zweck strafgesetzwidrig ist (Kleene-„oder“). -/
def untersagungsgrundParagraph6 (v : Versammlung) : Wertung :=
  Wertung.oder (Wertung.ofBool v.zweckStrafgesetzwidrig) v.gefaehrdung

/-- § 13 Abs 1 VersG: die Versammlung wird gegen die Vorschriften des Gesetzes veranstaltet; im
    Modell nur die versäumte Anzeige (§ 2 Abs 1). -/
def untersagungsgrundParagraph13 (v : Versammlung) : Wertung := Wertung.ofBool (!angezeigtRechtzeitig v)

/-- Die gesetzliche Grundlage der Untersagung: § 6 Abs 1 oder § 13 Abs 1 VersG. `ja` bei einem entschiedenen Grund, `nein` nur,
    wenn beide Gründe verneint sind, sonst `offen`. -/
def gesetzlicheGrundlage (v : Versammlung) : Wertung :=
  Wertung.oder (untersagungsgrundParagraph6 v) (untersagungsgrundParagraph13 v)

/-- Der Sachverhalt der Eingriffsprüfung: Die Untersagung ist der Eingriff. -/
def sachverhaltEmrk (v : Versammlung) : Sachverhalt Ziel :=
  { schutzbereich := v.friedlich, eingriff := true, gesetzlicheGrundlage := gesetzlicheGrundlage v,
    ziel := v.genanntesZiel, zielVerfolgt := v.zielVerfolgt, verhaeltnismaessig := v.verhaeltnismaessig }

/-- Dasselbe für Art 12 StGG: das Ziel ist im Modell ein öffentliches Interesse. -/
def sachverhaltStGG (v : Versammlung) : Sachverhalt Interesse :=
  { schutzbereich := v.friedlich, eingriff := true, gesetzlicheGrundlage := gesetzlicheGrundlage v,
    ziel := v.genanntesZiel.map (fun _ => .oeffentlich), zielVerfolgt := v.zielVerfolgt,
    verhaeltnismaessig := v.verhaeltnismaessig }

/-- Prüfung nach Art 11 EMRK. -/
def pruefeArt11 (v : Versammlung) : Ergebnis := pruefe art11 (sachverhaltEmrk v)

/-- Prüfung nach Art 12 StGG; `staatsbuerger`: der Veranstalter ist österreichischer Staatsbürger. -/
def pruefeArt12 (staatsbuerger : Bool) (v : Versammlung) : Ergebnis :=
  art12 staatsbuerger (sachverhaltStGG v)

/-- Hauptfall: 72 Stunden vorher angezeigt, nur Störung, Behörde nennt die Ordnung als Ziel, Abwägung zugunsten der Versammlung
    (Untersagung nicht notwendig). **Angenommene Wertungen (Sachverhalt des Falls):** friedlich, keine Gefährdung der öffentlichen
    Sicherheit (der Fall sagt, die Behörde behaupte sie nicht; das Modell nimmt daraus an, dass sie nicht vorliegt), das genannte Ziel wird
    tatsächlich verfolgt, die Untersagung ist nicht verhältnismäßig. **Angenommene Tatsache (Voreinstellung):** kein Zweck gegen die
    Strafgesetze (`zweckStrafgesetzwidrig` hat die Voreinstellung `false`; der Fall sagt, ein solcher werde nicht behauptet). -/
def hauptfall : Versammlung :=
  { stundenVorherAngezeigt := 72, stoerung := true, genanntesZiel := some .aufrechterhaltungDerOrdnung,
    gefaehrdung := .nein, friedlich := .ja, zielVerfolgt := .ja, verhaeltnismaessig := .nein }

/-- Variante B: konkrete Gefährdung der öffentlichen Sicherheit; Untersagung als letztes Mittel. **Angenommene Wertungen:**
    friedlich, Gefährdung, das Ziel wird verfolgt, die Untersagung ist verhältnismäßig. Die erwartete Gewalt geht dabei **nicht von den
    Teilnehmern** aus: Sonst wäre die Versammlung nicht „friedlich“ im Sinn des Art 11 Abs 1 EMRK und der Schutzbereich entfiele (ein `nein` bei
    `friedlich` gibt `nichtBetroffen`, siehe das Beispiel zur Nichtleerheit am Ende der Datei). Auch hier gilt die Voreinstellung `false` für
    `zweckStrafgesetzwidrig`. -/
def varianteB : Versammlung :=
  { stundenVorherAngezeigt := 72, gefaehrdung := .ja, genanntesZiel := some .oeffentlicheSicherheit,
    friedlich := .ja, zielVerfolgt := .ja, verhaeltnismaessig := .ja }

/-- Variante C: nur 24 Stunden vorher angezeigt, sonst wie der Hauptfall (nur Störung, Ziel Ordnung,
    Abwägung zugunsten der Versammlung). -/
def varianteC : Versammlung :=
  { hauptfall with stundenVorherAngezeigt := 24 }

/-- Eine bloße Störung trägt die Untersagung nicht: Ist rechtzeitig angezeigt und liegt weder ein
    strafgesetzwidriger Zweck noch eine Gefährdung vor, fehlt die gesetzliche Grundlage, gleich ob die
    Versammlung stört, welches Ziel die Behörde nennt und wie die Abwägung ausfiele (auch wenn sie offen ist). Der Eingriff ist
    dann nach Art 11 EMRK verletzt. -/
theorem stoerung_allein_genuegt_nicht (v : Versammlung) (hz : v.zweckStrafgesetzwidrig = false)
    (hg : v.gefaehrdung = .nein) (ha : 48 ≤ v.stundenVorherAngezeigt) (hf : v.friedlich = .ja) :
    pruefeArt11 v = .verletzt .keineGesetzlicheGrundlage := by
  simp [pruefeArt11, pruefe, mangel?, sachverhaltEmrk, gesetzlicheGrundlage, untersagungsgrundParagraph6,
    untersagungsgrundParagraph13, angezeigtRechtzeitig, Wertung.oder, Wertung.ofBool, hz, hg, ha, hf]

/-- Hauptfall: verletzt, weil keine gesetzliche Grundlage besteht (beide Grundrechte). -/
theorem hauptfall_verletzt :
    pruefeArt11 hauptfall = .verletzt .keineGesetzlicheGrundlage ∧
    pruefeArt12 true hauptfall = .verletzt .keineGesetzlicheGrundlage := by
  decide

/-- Bei Gefährdung der öffentlichen Sicherheit und Verhältnismäßigkeit (letztes Mittel):
    gerechtfertigt; bei möglicher Auflage (nicht verhältnismäßig): verletzt; ist die Abwägung nicht entschieden:
    offen (nie gerechtfertigt). -/
theorem variante_b :
    pruefeArt11 varianteB = .gerechtfertigt ∧
    pruefeArt11 { varianteB with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    pruefeArt11 { varianteB with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit := by
  decide

/-- Bei sonst gleichem Sachverhalt (Gesetzesgrundlage, Schutzbereich, Eingriff, zulässiges Ziel der
    öffentlichen Sicherheit, das tatsächlich verfolgt wird) entscheidet allein die Verhältnismäßigkeit: `ja` gibt gerechtfertigt,
    `nein` verletzt, `offen` offen. -/
theorem haengt_an_verhaeltnismaessigkeit (v : Versammlung) (hg : gesetzlicheGrundlage v = .ja)
    (hf : v.friedlich = .ja) (hz : v.genanntesZiel = some .oeffentlicheSicherheit) (hv : v.zielVerfolgt = .ja) :
    (v.verhaeltnismaessig = .ja → pruefeArt11 v = .gerechtfertigt) ∧
    (v.verhaeltnismaessig = .nein → pruefeArt11 v = .verletzt .unverhaeltnismaessig) ∧
    (v.verhaeltnismaessig = .offen → pruefeArt11 v = .offen .verhaeltnismaessigkeit) := by
  apply entscheidet_verhaeltnismaessig art11 (sachverhaltEmrk v) .oeffentlicheSicherheit hf rfl hg hz _ hv
  decide

/-- Variante C: Die verspätete Anzeige gibt eine gesetzliche Grundlage (§ 13 Abs 1). Wie im Hauptfall
    fällt die Abwägung zugunsten der Versammlung aus, daher ist die Untersagung unverhältnismäßig;
    wäre sie notwendig, wäre sie gerechtfertigt. -/
theorem variante_c :
    angezeigtRechtzeitig varianteC = false ∧ gesetzlicheGrundlage varianteC = .ja ∧
    varianteC.gefaehrdung = .nein ∧
    pruefeArt11 varianteC = .verletzt .unverhaeltnismaessig ∧
    pruefeArt11 { varianteC with verhaeltnismaessig := .ja } = .gerechtfertigt := by
  decide

/-- Variante D: Art 12 StGG ist für den Drittstaatsangehörigen nicht einschlägig, Art 11 EMRK schon. -/
theorem variante_d :
    pruefeArt12 false varianteB = .nichtBetroffen ∧ pruefeArt11 varianteB = .gerechtfertigt := by
  decide

/-- Für einen Staatsbürger ergeben Art 11 EMRK und Art 12 StGG im Modell dasselbe Ergebnis, sofern
    die Behörde kein Ziel oder ein Ziel aus dem Katalog des Art 11 Abs 2 EMRK nennt. -/
theorem staatsbuerger_beide_gleich_allgemein (v : Versammlung)
    (hz : v.genanntesZiel = none ∨ ∃ z, v.genanntesZiel = some z ∧ z ∈ art11.ziele) :
    pruefeArt12 true v = pruefeArt11 v := by
  have hu : ∀ w : Wertung, Wertung.und w .ja = w := fun w => by cases w <;> rfl
  unfold pruefeArt12 pruefeArt11 art12 pruefeStGG sachverhaltStGG sachverhaltEmrk
  rcases hz with h | ⟨z, h, hm⟩
  · simp [pruefe, mangel?, erstOffen, zielZulaessig, Wertung.ofBool, hu, h]
  · simp only [h, Option.map_some]
    have h1 : (Interesse.oeffentlich ∈ oeffentlichesInteresse.ziele) := by decide
    simp [pruefe, mangel?, erstOffen, zielZulaessig, Wertung.ofBool, hu, h1, hm]

/-- Gegenbeispiel zur Allgemeinheit: Nennt die Behörde ein Ziel außerhalb des Katalogs von Art 11
    Abs 2 EMRK (guten Ruf schützen), verletzt das Art 11 EMRK, im Modell aber nicht Art 12 StGG. -/
theorem artikel_koennen_abweichen :
    pruefeArt11 { varianteB with genanntesZiel := some .gutenRufSchuetzen }
      = .verletzt .keinLegitimesZiel ∧
    pruefeArt12 true { varianteB with genanntesZiel := some .gutenRufSchuetzen } = .gerechtfertigt := by
  decide

/-- Die drei Fälle im Einzelnen. -/
theorem staatsbuerger_beide_gleich :
    pruefeArt12 true hauptfall = pruefeArt11 hauptfall ∧
    pruefeArt12 true varianteB = pruefeArt11 varianteB ∧
    pruefeArt12 true varianteC = pruefeArt11 varianteC := by
  decide

/-- Nichtleerheit: Schutzbereich nicht eröffnet (nicht friedlich) und kein Ziel genannt sind
    erreichbar. -/
example :
    pruefeArt11 { varianteB with friedlich := .nein } = .nichtBetroffen ∧
    pruefeArt11 { varianteB with genanntesZiel := none } = .verletzt .keinLegitimesZiel := by
  decide

/-- **Offene Wertungen:** Ist die Gefährdung nicht entschieden (und die Anzeige rechtzeitig), ist auch die gesetzliche Grundlage
    offen: Das Ergebnis ist offen (nie gerechtfertigt), solange keine andere Stufe schon scheitert. Ist die Untersagung
    aber unverhältnismäßig (`nein`, wie im Hauptfall), steht die Verletzung fest, auch bei offener Gefährdung (ein feststehender
    Mangel schlägt `offen`). Ob die Versammlung friedlich ist, offen: dann ist der Schutzbereich offen. Eine verspätete Anzeige
    gibt die Grundlage auch bei offener Gefährdung (§ 13 Abs 1). -/
theorem offene_wertungen :
    pruefeArt11 { hauptfall with gefaehrdung := .offen, verhaeltnismaessig := .ja } = .offen .gesetzlicheGrundlage ∧
    pruefeArt11 { hauptfall with gefaehrdung := .offen } = .verletzt .unverhaeltnismaessig ∧
    pruefeArt11 { hauptfall with friedlich := .offen } = .offen .schutzbereich ∧
    pruefeArt11 { varianteC with gefaehrdung := .offen } = .verletzt .unverhaeltnismaessig ∧
    pruefeArt12 true { hauptfall with gefaehrdung := .offen, verhaeltnismaessig := .ja } = .offen .gesetzlicheGrundlage := by
  decide

/-- Nur mit den Voreinstellungen (alle Wertungen offen) entscheidet der Fall nichts: Der Schutzbereich ist offen. Das gilt nur, solange
    `friedlich` offen ist: Die Voreinstellungen der Tatsachen (`genanntesZiel` ist `none`, `zweckStrafgesetzwidrig` ist `false`) entscheiden
    mit: Ist `friedlich` entschieden (`ja`), ist das Ergebnis schon `verletzt` (kein Ziel genannt). -/
example : pruefeArt11 { stundenVorherAngezeigt := 72 } = .offen .schutzbereich := by decide

end AustrianLawLean.Faelle.Versammlung
