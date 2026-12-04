import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Fall 4: Das künstliche Bein — Körperverletzung oder Sachbeschädigung?

## Sachverhalt

Eine Person beschädigt oder zerstört das künstliche Bein (Prothese) einer anderen Person. Auf den
ersten Blick klingt die Frage simpel — **Körperverletzung oder Sachbeschädigung?** —, aber sie
verzweigt in einen ganzen Entscheidungsbaum durch das österreichische Straf- und Schadenersatzrecht:

1. **Art der Prothese:** Ist sie **fest in den Körper implantiert** (z. B. Knie- oder Hüft-Endoprothese,
   Knochennagel) oder **abnehmbar** (Exoprothese)?
2. **Kenntnis und Vorsatz des Täters:** Hat er von der Prothese gewusst und sie **gezielt**
   zerstört? Wollte er das Opfer am Bein verletzen, **ohne zu wissen**, dass es eine abnehmbare
   Prothese ist? Ging die Prothese im **Streit oder Gerangel** zu Bruch (mit oder ohne
   Eventualvorsatz auf die Prothese)? Oder war es ein **rein fahrlässiger Unfall**?
3. **Folgen:** Blieb das Opfer körperlich unverletzt, kam es zu einer **Begleitverletzung** (etwa
   durch Sturz oder am Stumpf) oder gar zu einer **schweren Dauerfolge**?
4. **Strafrecht vs. Zivilrecht:** Welche Paragraphen des StGB greifen (samt Versuch § 15 und
   echter Konkurrenz § 28), und was gilt daneben für den **Schadenersatz** nach ABGB (Ersatz der
   Prothese, Heilungskosten, vermehrte Bedürfnisse, Schmerzengeld)?

## Was der Fall zeigt

Der Fall führt quer durch das Strafgesetzbuch (§§ 5, 6, 7, 15, 17, 28, 57, 83, 84, 85, 88, 125,
126 StGB), das Schadenersatzrecht des ABGB (§§ 1295, 1323, 1325 ABGB) und vier zentrale
Rechtssätze des Obersten Gerichtshofs (RS0092466, RS0115363, RS0098852, RS0093212, RS0031108).
Dabei deckt das Modell mehrere juristische Überraschungen auf:

* **Fest implantiert = Körperteil, abnehmbar = fremde Sache (OGH RS0092466):** Ein Implantat fällt
  nicht unter den Sachbegriff des § 125 StGB, sondern ist Teil des Körpers (§§ 83 ff StGB). Eine
  abnehmbare Prothese ist umgekehrt eine fremde bewegliche Sache (§§ 125, 126 StGB).
* **Das Unwissenheits-Paradoxon (`unwissenheits_paradoxon`):** Schlägt ein Angreifer gezielt auf
  das Bein, ohne zu wissen, dass es eine abnehmbare 20 000-€-Prothese ist, und verletzt das Opfer
  körperlich nicht, macht er sich **nicht wegen Sachbeschädigung** strafbar (kein Vorsatz auf eine
  Sache, und fahrlässige Sachbeschädigung ist nach § 7 Abs 1 StGB straflos!), wohl aber wegen
  **versuchter Körperverletzung** (§§ 15, 83 Abs 1 StGB, bloß relativ untauglicher Versuch nach
  OGH RS0115363 und RS0098852) — und muss zivilrechtlich dennoch die vollen 20 000 € ersetzen!
* **Teure Prothese strenger bedroht als einfache Körperverletzung (`abnehmbar_gezielt_teure_prothese`):**
  Die gezielte Zerstörung einer abnehmbaren Prothese über 5 000 € ist schwere Sachbeschädigung
  (§ 126 Abs 1 Z 7 StGB: bis **2 Jahre**) — doppelt so hoch wie die einfache vorsätzliche
  Körperverletzung (§ 83 Abs 1 StGB: bis **1 Jahr**).
* **Strafrechtlich straflos, zivilrechtlich voll haftbar (`fahrlassiger_unfall_strafrecht_vs_zivilrecht`):**
  Wer eine abnehmbare Prothese leicht fahrlässig zerstört, ohne den Träger zu verletzen, begeht
  überhaupt keine Straftat (§ 7 Abs 1 StGB), haftet aber zivilrechtlich auf vollen Wertersatz
  (§§ 1295 Abs 1, 1323 ABGB) — ohne Schmerzengeld (§ 1325 ABGB).

## Verwendete Normen und Zitate

Fassung: RIS, geltende Fassung am 4. Dezember 2026.

* **StGB § 5 (`NOR12029546`):** „(1) Vorsätzlich handelt, wer einen Sachverhalt verwirklichen will,
  der einem gesetzlichen Tatbild entspricht; dazu genügt es, daß der Täter diese Verwirklichung
  ernstlich für möglich hält und sich mit ihr abfindet.“
* **StGB § 6 (`NOR40173602`):** Fahrlässigkeit (Abs 1–2) und grobe Fahrlässigkeit (Abs 3:
  „ungewöhnlich und auffallend sorgfaltswidrig“).
* **StGB § 7 Abs 1 (`NOR12029548`):** „Wenn das Gesetz nichts anderes bestimmt, ist nur vorsätzliches
  Handeln strafbar.“
* **StGB § 15 (`NOR12029556`):** Versuch und absolut untauglicher Versuch (Abs 3).
* **StGB § 17 (`NOR12029558`):** Verbrechen (vorsätzlich, > 3 Jahre) und Vergehen.
* **StGB § 28 Abs 1 (`NOR12029570`):** „Hat jemand durch eine Tat oder durch mehrere selbständige
  Taten mehrere strafbare Handlungen derselben oder verschiedener Art begangen und wird über diese
  strafbaren Handlungen gleichzeitig erkannt, so ist, wenn die zusammentreffenden Gesetze nur
  Freiheitsstrafen oder nur Geldstrafen vorsehen, auf eine einzige Freiheitsstrafe oder Geldstrafe
  zu erkennen. Diese Strafe ist nach dem Gesetz zu bestimmen, das die höchste Strafe androht. Von
  der außerordentlichen Strafmilderung abgesehen, darf jedoch keine geringere Strafe als die höchste
  der in den zusammentreffenden Gesetzen vorgesehenen Mindeststrafen verhängt werden.“
* **StGB § 57 (`NOR40166555`):** Verjährung der Strafbarkeit.
* **StGB §§ 83 (`NOR40217848`), 84 (`NOR40177255`), 88 (`NOR40177257`):** Körperverletzung, schwere
  und fahrlässige Körperverletzung (siehe `StGB/Delikte.lean`).
* **StGB § 85 Abs 2 (`NOR40217849`):** „Mit Freiheitsstrafe von einem bis zu zehn Jahren ist zu
  bestrafen, wer einen anderen am Körper verletzt oder an der Gesundheit schädigt und dadurch, wenn
  auch nur fahrlässig, eine schwere Dauerfolge (Abs. 1) beim Verletzten herbeiführt.“
* **StGB §§ 125 (`NOR12029668`), 126 (`NOR40177259`):** Sachbeschädigung (bis 6 Monate) und schwere
  Sachbeschädigung (> 5 000 €: bis 2 Jahre; > 300 000 €: 6 Monate bis 5 Jahre).
* **ABGB § 1295 Abs 1 (`NOR12019037`):** „Jedermann ist berechtigt, von dem Beschädiger den Ersatz
  des Schadens, welchen dieser ihm aus Verschulden zugefügt hat, zu fordern; der Schaden mag durch
  Übertretung einer Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein.“
* **ABGB § 1323 (`NOR12019067`):** „Um den Ersatz eines verursachten Schadens zu leisten, muß Alles
  in den vorigen Stand zurückversetzt, oder, wenn dieses nicht thunlich ist, der Schätzungswerth
  vergütet werden.“
* **ABGB § 1325 (`NOR12019069`):** „Wer jemanden an seinem Körper verletzet, bestreitet die
  Heilungskosten des Verletzten; ersetzet ihm den entgangenen, oder wenn der Beschädigte zum Erwerb
  unfähig wird, auch den künftig entgehenden Verdienst und bezahlt ihm auf Verlangen überdieß ein den
  erhobenen Umständen angemessenes Schmerzengeld.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0092466** (`12Os106/88`, 6. Oktober 1988, `SSt 59/73`, Normen: `StGB §83; StGB §84 Abs1;
  StGB §125`): „Ein (hier zwecks Stabilisierung des Nasenrückens vor längerer Zeit) implantierter
  Knochenspan ist keine unter den Sachbegriff fallende Prothese, sondern Teil des Körpers des
  Verletzten.“ (Umkehrschluss: eine nicht fest implantierte, abnehmbare Prothese fällt unter den
  Sachbegriff des § 125 StGB.)
* **OGH RS0115363** (`ECLI:AT:OGH0002:2001:RS0115363`) und **OGH RS0098852**
  (`ECLI:AT:OGH0002:1982:RS0098852`, Norm: `StGB §15 Abs3`): Die Versuchstauglichkeit ist nach
  generalisierender ex-ante-Betrachtung am Tatplan zu prüfen; scheitert die Tatvollendung nur an
  zufälligen Umständen des konkreten Einzelfalls (hier: dass das getroffene Bein eine Prothese ist),
  liegt ein bloß *relativ* untauglicher — und damit strafbarer — Versuch vor.
* **OGH RS0093212** (`ECLI:AT:OGH0002:1978:RS0093212`, Norm: `StGB §125`): Die Sachbeschädigung
  verlangt nur den bedingten Vorsatz (Eventualvorsatz) nach § 5 Abs 1 StGB.
* **OGH RS0031108** (`2Ob257/64` bis `7Ob170/25p`, zuletzt 15. April 2026, Norm: `ABGB §1325`):
  Die Ersatzpflicht nach § 1325 ABGB umfasst über den Wortlaut hinaus auch die Kosten aus einer
  Vermehrung der Bedürfnisse des Verletzten (z. B. laufende Hilfsmittel oder Spezialversorgung).

## Nicht modelliert

* **Abgelegte Prothese vs. getragene Prothese bei Nötigung oder Freiheitsentziehung:** Wer eine
  abgenommene Prothese wegnimmt oder versteckt, um das Opfer am Fortbewegen zu hindern, kann sich
  zusätzlich nach § 99 (Freiheitsentziehung) oder § 105 (Nötigung) strafbar machen; hier geprüft
  werden die Zerstörungs- und Verletzungsdelikte.
* **Psychische Gesundheitsschädigung durch Zerstörung einer abnehmbaren Prothese:** Löst der
  Verlust der Prothese im Einzelfall eine krankheitswertige psychische Störung aus, kann auch bei
  einer abnehmbaren Prothese eine Gesundheitsschädigung (§ 83 / § 88 StGB) eintreten; im Modell wird
  dies über `koerperverletzungEingetreten` abgebildet.
* **Versicherungs- und Regressfragen** (Sozialversicherungsträger § 332 ASVG, Haftpflichtversicherung,
  Mitverschulden § 1304 ABGB), **Rücktritt vom Versuch** (§ 16 StGB) sowie **Notwehr** (§ 3 StGB,
  siehe `StGB/AllgemeinerTeil.lean`).
* **Differenzierung zwischen Reparatur und Neuanschaffung** (Zeitwert vs. Neuwert im Rahmen des
  § 1323 ABGB; im Modell als Parameter `protheseWertCent`) sowie das genaue Ausmaß des
  Schmerzengeldes (`schmerzengeldAngemessenCent` als Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Prothese

open StGB.AllgemeinerTeil StGB.Delikte

/-! ## Entscheidungsbaum: Sachverhaltsmodell -/

/-- Abgrenzung des Tatobjekts nach OGH RS0092466 (`12Os106/88`): fest in den Körper eingegliedertes
    Implantat (= Körperteil) vs. abnehmbare Exoprothese (= fremde bewegliche Sache). -/
inductive ProthesenArt where
  /-- Fest implantiert (z. B. Endoprothese, Knochennagel): Teil des Körpers, keine Sache (RS0092466). -/
  | festImplantiert
  /-- Abnehmbare Prothese (Exoprothese): fremde bewegliche Sache iSd § 125 StGB (RS0092466). -/
  | abnehmbar
  deriving DecidableEq, Repr

/-- Subjektive Tatseite und Tathergang (§§ 5, 6, 7 Abs 1 StGB, OGH RS0093212). -/
inductive SchuldRichtung where
  /-- Täter weiß von der Prothese und zerstört sie vorsätzlich (§ 5 Abs 1, RS0093212). -/
  | gezieltAufProthese
  /-- Täter will das Opfer am Bein verletzen (§ 83 Abs 1), weiß aber nicht, dass es eine Prothese ist. -/
  | gezieltAufBeinOhneKenntnis
  /-- Allgemeiner Angriff oder Streit (§ 83 Abs 1); Täter findet sich mit der Beschädigung der
      Prothese ab (Eventualvorsatz nach § 5 Abs 1, RS0093212). -/
  | streitMitEventualvorsatzProthese
  /-- Allgemeiner Angriff oder Streit (§ 83 Abs 1); die Beschädigung der Prothese ist vom Vorsatz
      nicht umfasst (nur fahrlässige Begleitfolge, § 6). -/
  | streitOhneProthesenvorsatz
  /-- Kein Vorsatz: leichte Fahrlässigkeit (§ 6 Abs 1 und 2 StGB, z. B. Unachtsamkeit im Verkehr). -/
  | fahrlaessigLeicht
  /-- Kein Vorsatz: grobe Fahrlässigkeit (§ 6 Abs 3 StGB). -/
  | fahrlaessigGrob
  deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt eines Prothesenfalls (Straf- und Zivilrecht). -/
structure ProtheseFall where
  art : ProthesenArt
  schuld : SchuldRichtung
  /-- Schaden an der Prothese in Cent (relevant für §§ 125, 126 Abs 1 Z 7 StGB und §§ 1295, 1323 ABGB). -/
  protheseWertCent : Nat
  /-- Ist tatsächlich eine Körperverletzung oder Gesundheitsschädigung eingetreten (bei Implantat
      durch dessen Zerstörung, bei abnehmbarer Prothese etwa am Stumpf oder durch Sturz)? -/
  koerperverletzungEingetreten : Bool
  /-- Heilungsdauer oder Berufsunfähigkeit der eingetretenen Körperverletzung in Tagen (§ 84 Abs 1,
      § 88 Abs 2 Z 2 StGB). -/
  heilungsdauerTage : Nat
  /-- An sich schwere Verletzung oder Gesundheitsschädigung (§ 84 Abs 1 StGB). -/
  anSichSchwer : Bool
  /-- Schwere Dauerfolge im Sinn des § 85 Abs 1 StGB (z. B. dauerhafte Gehunfähigkeit / Siechtum). -/
  schwereDauerfolge : Bool
  /-- War eine eingetretene Körperverletzung vom Verletzungsvorsatz (§ 5 Abs 1) umfasst?
      (Bei `false` ist eine Begleitverletzung, z. B. durch unerwarteten Sturz, fahrlässig nach § 88.) -/
  begleitverletzungVorsatz : Bool
  /-- Heilungskosten in Cent (§ 1325 ABGB). -/
  heilungskostenCent : Nat
  /-- Entgangener Verdienst in Cent (§ 1325 ABGB). -/
  verdienstentgangCent : Nat
  /-- Vermehrte Bedürfnisse in Cent (§ 1325 ABGB iVm OGH RS0031108). -/
  vermehrteBeduerfnisseCent : Nat
  /-- Angemessenes Schmerzengeld in Cent (§ 1325 ABGB, unbestimmter Begriff als Parameter). -/
  schmerzengeldAngemessenCent : Nat
  deriving DecidableEq, Repr

/-! ## Strafrechtliche Prüfung (§§ 5, 6, 7, 15, 28, 83, 84, 85, 88, 125, 126 StGB) -/

/-- Ehrliches Ergebnis der Sachbeschädigungsprüfung (§§ 125, 126 StGB): unterscheidet ausdrücklich
    zwischen fehlendem Sachobjekt (OGH RS0092466), fehlendem Vorsatz (§ 7 Abs 1 StGB) und den
    Strafdrohungen der §§ 125 und 126 StGB. -/
inductive SachbeschaedigungBefund where
  /-- Implantat ist Körperteil, keine fremde Sache (OGH RS0092466). -/
  | keinTatbestandKeinSachobjekt
  /-- Kein Vorsatz auf Beschädigung einer Sache (§ 5 Abs 1, § 7 Abs 1 StGB: fahrlässige
      Sachbeschädigung ist nicht strafbar). -/
  | keinTatbestandKeinVorsatz
  /-- § 125 StGB (Schaden ≤ 5 000 €): Freiheitsstrafe bis 6 Monate. -/
  | strafbar125 (rahmen : Strafdrohung)
  /-- § 126 StGB (Schaden > 5 000 €: bis 2 Jahre; > 300 000 €: 6 Monate bis 5 Jahre). -/
  | strafbar126 (rahmen : Strafdrohung)
  deriving DecidableEq, Repr

/-- Hat der Täter zumindest Eventualvorsatz (§ 5 Abs 1 StGB, OGH RS0093212) auf Beschädigung der
    Prothese? -/
def hatProthesenVorsatz : SchuldRichtung → Bool
  | .gezieltAufProthese => true
  | .streitMitEventualvorsatzProthese => true
  | _ => false

/-- Hat der Täter zumindest Eventualvorsatz (§ 5 Abs 1 StGB) auf eine Körperverletzung (§ 83 Abs 1)? -/
def hatKoerperverletzungsvorsatz (f : ProtheseFall) : Bool :=
  match f.schuld with
  | .gezieltAufBeinOhneKenntnis => true
  | .streitMitEventualvorsatzProthese => true
  | .streitOhneProthesenvorsatz => true
  | .gezieltAufProthese =>
    -- Bei einem fest implantierten Körperteil richtet sich der gezielte Angriff gegen den Körper.
    f.art == .festImplantiert || f.begleitverletzungVorsatz
  | .fahrlaessigLeicht => false
  | .fahrlaessigGrob => false

/-- Prüfung der Sachbeschädigung (§§ 125, 126 StGB iVm § 5 Abs 1, § 7 Abs 1 StGB, OGH RS0092466 und
    OGH RS0093212). -/
def pruefeSachbeschaedigung (f : ProtheseFall) : SachbeschaedigungBefund :=
  match f.art with
  | .festImplantiert => .keinTatbestandKeinSachobjekt
  | .abnehmbar =>
    if !hatProthesenVorsatz f.schuld then
      .keinTatbestandKeinVorsatz
    else
      let rahmen := strafrahmenSachbeschaedigung f.protheseWertCent false
      if wertgrenzeKleinCent < f.protheseWertCent then
        .strafbar126 rahmen
      else
        .strafbar125 rahmen

/-- Strafdrohung eines Sachbeschädigungsbefunds (`.straflos`, wenn kein Tatbestand vorliegt). -/
def rahmenSachbeschaedigung : SachbeschaedigungBefund → Strafdrohung
  | .strafbar125 r => r
  | .strafbar126 r => r
  | _ => .straflos

/-- Ehrliches Ergebnis der Körperverletzungsprüfung (§§ 83, 84, 85, 88, 15 StGB). -/
inductive KoerperverletzungBefund where
  /-- Kein Körperverletzungstatbestand (weder Verletzung noch vorsätzlicher Verletzungsversuch). -/
  | keinTatbestand
  /-- §§ 15, 83 Abs 1 StGB: strafbarer (bloß relativ untauglicher) Versuch der Körperverletzung
      (OGH RS0115363, RS0098852). -/
  | versuch83 (rahmen : Strafdrohung)
  /-- § 88 Abs 2 Z 2 StGB: leichte Fahrlässigkeit mit ≤ 14 Tagen Heilungsdauer (nicht schwer) →
      Strafausschließungsgrund. -/
  | straflosNach88Abs2
  /-- § 88 Abs 1, 3 oder 4 StGB: strafbare fahrlässige Körperverletzung. -/
  | vollendetFahrlaessig88 (rahmen : Strafdrohung)
  /-- § 83 Abs 1 StGB: einfache vorsätzliche Körperverletzung (bis 1 Jahr). -/
  | vollendetVorsatz83 (rahmen : Strafdrohung)
  /-- § 84 Abs 4 StGB: schwere vorsätzliche Körperverletzung (6 Monate bis 5 Jahre). -/
  | vollendetSchwer84 (rahmen : Strafdrohung)
  /-- § 85 Abs 2 StGB: Körperverletzung mit schweren Dauerfolgen (1 bis 10 Jahre — Verbrechen). -/
  | vollendetDauerfolge85 (rahmen : Strafdrohung)
  deriving DecidableEq, Repr

/-- Hilfskonstruktion einer `Koerperverletzung` aus `StGB.Delikte` für die Weiterverwendung von
    `strafrahmenKv` (§§ 83, 84, 88 StGB). -/
def zuDeliktKv (schuld : KvSchuldform) (f : ProtheseFall) : Koerperverletzung :=
  { schuld := schuld,
    heilungsdauerTage := f.heilungsdauerTage,
    anSichSchwer := f.anSichSchwer,
    geschuetzteBerufsgruppe := false,
    beamterZeugeSachverstaendiger := false,
    qualifikation84Abs5 := false,
    opferAngehoeriger := false,
    taeterGesundheitsberuf := false,
    groessereZahlMenschen := false }

/-- Prüfung der Körperverletzungsdelikte (§§ 83, 84, 85, 88, 15 StGB iVm OGH RS0092466, RS0115363,
    RS0098852). Bei `art = .abnehmbar` ohne körperliche Begleitverletzung, aber mit
    Verletzungsvorsatz prüft `pruefeVersuch` aus `StGB.AllgemeinerTeil` den relativ untauglichen
    Versuch (`absolutUntauglich := false`). -/
def pruefeKoerperverletzung (f : ProtheseFall) : KoerperverletzungBefund :=
  if f.koerperverletzungEingetreten then
    if hatKoerperverletzungsvorsatz f && (f.art == .festImplantiert || f.begleitverletzungVorsatz) then
      if f.schwereDauerfolge then
        -- § 85 Abs 2 StGB: 1 bis 10 Jahre (12 bis 120 Monate)
        .vollendetDauerfolge85 (.freiheitsstrafeMonate 12 120)
      else
        let kv := zuDeliktKv .verletzungsvorsatz f
        let rahmen := strafrahmenKv kv
        if istSchwereKv kv then .vollendetSchwer84 rahmen
        else .vollendetVorsatz83 rahmen
    else
      -- Fahrlässige Körperverletzung (§ 88 StGB) — entweder Unfall oder fahrlässige Begleitverletzung
      let fschuld : KvSchuldform :=
        match f.schuld with
        | .fahrlaessigGrob => .grobeFahrlaessigkeit
        | _ => .leichteFahrlaessigkeit
      let rahmen := strafrahmenKv (zuDeliktKv fschuld f)
      match rahmen with
      | .straflos => .straflosNach88Abs2
      | r => .vollendetFahrlaessig88 r
  else
    -- Keine körperliche Verletzung eingetreten: Versuchsprüfung nach § 15 StGB (OGH RS0115363, RS0098852)
    let v : VersuchsLage :=
      { vorsaetzlich := hatKoerperverletzungsvorsatz f,
        ausfuehrungsnah := true,
        vollendet := false,
        -- Schlag auf ein vermeintlich echtes Bein ist nur relativ untauglich (RS0115363, RS0098852)
        absolutUntauglich := false,
        fehlgeschlagen := true,
        freiwilligerRuecktritt := false }
    match pruefeVersuch v with
    | .strafbarVersuch => .versuch83 (.freiheitsstrafeMonate 0 12)
    | _ => .keinTatbestand

/-- Strafdrohung eines Körperverletzungsbefunds (`.straflos`, wenn kein strafbarer Tatbestand). -/
def rahmenKoerperverletzung : KoerperverletzungBefund → Strafdrohung
  | .versuch83 r => r
  | .vollendetFahrlaessig88 r => r
  | .vollendetVorsatz83 r => r
  | .vollendetSchwer84 r => r
  | .vollendetDauerfolge85 r => r
  | _ => .straflos

/-- § 28 Abs 1 Satz 2 und 3 StGB (Absorptionsprinzip bei Zusammentreffen von Freiheitsstrafen):
    Es gilt die höchste Obergrenze und die höchste Mindeststrafe der zusammentreffenden Gesetze. -/
def kombiniereStrafdrohung28 (s1 s2 : Strafdrohung) : Strafdrohung :=
  match s1, s2 with
  | .straflos, s => s
  | s, .straflos => s
  | .lebenslang, _ => .lebenslang
  | _, .lebenslang => .lebenslang
  | .freiheitsstrafeMonate min1 max1, .freiheitsstrafeMonate min2 max2 =>
    .freiheitsstrafeMonate (max min1 min2) (max max1 max2)
  | .freiheitsstrafeMonate min1 max1, .nurGeldstrafe => .freiheitsstrafeMonate min1 max1
  | .nurGeldstrafe, .freiheitsstrafeMonate min2 max2 => .freiheitsstrafeMonate min2 max2
  | .nurGeldstrafe, .nurGeldstrafe => .nurGeldstrafe

/-- Strafrechtliches Gesamtergebnis samt Konkurrenzprüfung nach § 28 Abs 1 StGB. -/
structure StrafrechtGesamtBefund where
  sachbeschaedigung : SachbeschaedigungBefund
  koerperverletzung : KoerperverletzungBefund
  /-- Liegt echte Konkurrenz (§ 28 Abs 1 StGB) zwischen Sachbeschädigung und Körperverletzung vor? -/
  echteKonkurrenz28 : Bool
  /-- Gesamter Strafrahmen nach dem Absorptionsprinzip des § 28 Abs 1 StGB. -/
  gesamtrahmen : Strafdrohung
  deriving DecidableEq, Repr

/-- Strafrechtliche Gesamtprüfung eines Prothesenfalls (§§ 5, 6, 7, 15, 28, 83–85, 88, 125–126 StGB). -/
def pruefeStrafrecht (f : ProtheseFall) : StrafrechtGesamtBefund :=
  let sb := pruefeSachbeschaedigung f
  let kv := pruefeKoerperverletzung f
  let rSb := rahmenSachbeschaedigung sb
  let rKv := rahmenKoerperverletzung kv
  { sachbeschaedigung := sb,
    koerperverletzung := kv,
    echteKonkurrenz28 := rSb != .straflos && rKv != .straflos,
    gesamtrahmen := kombiniereStrafdrohung28 rSb rKv }

/-! ## Zivilrechtliche Schadenersatzprüfung (ABGB §§ 1295, 1323, 1325 + OGH RS0031108) -/

/-- Ergebnis der zivilrechtlichen Schadenersatzprüfung nach ABGB §§ 1295, 1323, 1325 und
    OGH RS0031108 (alle Beträge in Cent). -/
structure ZivilrechtBefund where
  /-- Ersatz für Beschädigung oder Zerstörung der Prothese (§§ 1295 Abs 1, 1323 ABGB bei
      abnehmbarer Prothese bzw. als Teil der Heilungskosten nach § 1325 ABGB bei Implantat):
      greift bei jedem Verschulden, auch leichter Fahrlässigkeit. -/
  protheseErsatzCent : Nat
  /-- Körperverletzungsersatz (§ 1325 ABGB + OGH RS0031108): Heilungskosten, Verdienstentgang,
      vermehrte Bedürfnisse und angemessenes Schmerzengeld — nur bei Körperverletzung. -/
  koerperschadenErsatzCent : Nat
  /-- Steht Schmerzengeld (§ 1325 ABGB) grundsätzlich zu? (Nur bei Verletzung am Körper.) -/
  schmerzengeldZulaessig : Bool
  /-- Gesamter zivilrechtlicher Ersatzbetrag in Cent. -/
  gesamtErsatzCent : Nat
  deriving DecidableEq, Repr

/-- Zivilrechtliche Prüfung nach ABGB §§ 1295 Abs 1, 1323, 1325 und OGH RS0031108:
    Alle modellierten `SchuldRichtung`-Fälle begründen zumindest leichtes Verschulden (§ 1295 Abs 1
    ABGB), sodass der Prothesenschaden (§ 1323 ABGB) stets zu ersetzen ist. Ansprüche nach § 1325
    ABGB (inkl. vermehrter Bedürfnisse nach OGH RS0031108 und Schmerzengeld) setzen dagegen eine
    eingetretene Körperverletzung voraus. -/
def pruefeZivilrecht (f : ProtheseFall) : ZivilrechtBefund :=
  let prothese := f.protheseWertCent
  let koerper :=
    if f.koerperverletzungEingetreten then
      f.heilungskostenCent + f.verdienstentgangCent +
      f.vermehrteBeduerfnisseCent + f.schmerzengeldAngemessenCent
    else 0
  { protheseErsatzCent := prothese,
    koerperschadenErsatzCent := koerper,
    schmerzengeldZulaessig := f.koerperverletzungEingetreten,
    gesamtErsatzCent := prothese + koerper }

/-! ## Allgemeine Struktursätze -/

/-- Rechtsprechungssatz (OGH RS0092466, `12Os106/88`, `SSt 59/73`):
    **Frage:** Ist das Zerstören oder Beschädigen einer *fest implantierten* Prothese (z. B. einer
    Endoprothese oder eines eingesetzten Knochenspans) Sachbeschädigung oder Körperverletzung?
    **Antwort:** Nein zu Sachbeschädigung, Ja zu Körperverletzung. Nach OGH RS0092466 ist ein fest
    in den Körper eingegliedertes Implantat *keine* fremde Sache im Sinn des § 125 StGB, sondern
    Teil des menschlichen Körpers — es greifen ausschließlich die Körperverletzungsdelikte
    (§§ 83, 84, 85 bzw. bei Fahrlässigkeit § 88 StGB), unabhängig von Vorsatz oder Wert. -/
theorem implantat_ist_koerperteil_keine_sachbeschaedigung (f : ProtheseFall)
    (h : f.art = .festImplantiert) :
    (pruefeStrafrecht f).sachbeschaedigung = .keinTatbestandKeinSachobjekt ∧
    (pruefeStrafrecht f).echteKonkurrenz28 = false := by
  simp [pruefeStrafrecht, pruefeSachbeschaedigung, rahmenSachbeschaedigung, h]

/-- Gesetzessatz zu § 7 Abs 1 iVm §§ 5 Abs 1, 125 StGB: Fehlt dem Täter jeder Vorsatz auf
    Beschädigung der Prothese (etwa bei Unkenntnis der Prothese, Streit ohne Eventualvorsatz auf
    die Prothese oder fahrlässigem Unfall), ist eine Strafbarkeit wegen Sachbeschädigung
    (§§ 125, 126 StGB) bei jedem beliebigen Wert der Prothese ausgeschlossen. -/
theorem kein_sachbeschaedigungsvorsatz_kein_125 (f : ProtheseFall)
    (ha : f.art = .abnehmbar) (hv : hatProthesenVorsatz f.schuld = false) :
    (pruefeStrafrecht f).sachbeschaedigung = .keinTatbestandKeinVorsatz ∧
    (pruefeStrafrecht f).echteKonkurrenz28 = false := by
  simp [pruefeStrafrecht, pruefeSachbeschaedigung, rahmenSachbeschaedigung, ha, hv]

/-- Gesetzessatz zu §§ 1295 Abs 1, 1323 ABGB: Unabhängig davon, ob die Prothese implantiert oder
    abnehmbar ist und ob Vorsatz oder bloß leichte Fahrlässigkeit vorliegt, schuldet der schuldhaft
    Handelnde zivilrechtlich immer zumindest den Ersatz des Prothesenschadens (`protheseWertCent`) —
    selbst dann, wenn strafrechtlich gar kein Tatbestand verwirklicht ist. -/
theorem zivilrecht_ersetzt_prothese_immer (f : ProtheseFall) :
    (pruefeZivilrecht f).protheseErsatzCent = f.protheseWertCent ∧
    f.protheseWertCent ≤ (pruefeZivilrecht f).gesamtErsatzCent := by
  simp [pruefeZivilrecht]

/-! ## Durchgerechnete Zweige des Entscheidungsbaums -/

/-- Basiswerte für die Vergleichsfälle: eine hochwertige abnehmbare Beinprothese um 20 000 €
    (`2 000 000` Cent), zunächst ohne eingetretene Körperverletzung. -/
def basisAbnehmbar : ProtheseFall :=
  { art := .abnehmbar,
    schuld := .gezieltAufProthese,
    protheseWertCent := 2000000,
    koerperverletzungEingetreten := false,
    heilungsdauerTage := 0,
    anSichSchwer := false,
    schwereDauerfolge := false,
    begleitverletzungVorsatz := false,
    heilungskostenCent := 0,
    verdienstentgangCent := 0,
    vermehrteBeduerfnisseCent := 0,
    schmerzengeldAngemessenCent := 0 }

/-- Zweig 1 (Abnehmbare Prothese, gezielte Zerstörung mit Kenntnis):
    **Frage:** Jemand weiß, dass eine Person eine *abnehmbare* Hightech-Beinprothese (Wert 20 000 €)
    trägt, und schlägt sie gezielt kaputt, ohne den Menschen selbst zu verletzen. Körperverletzung
    oder Sachbeschädigung — und wie streng ist die Strafdrohung?
    **Antwort:** Schwere Sachbeschädigung (§ 126 Abs 1 Z 7 StGB, Schaden > 5 000 €), keine
    Körperverletzung. Überraschend: Die Strafdrohung beträgt bis zu **2 Jahre** (24 Monate) —
    doppelt so viel wie die einfache vorsätzliche Körperverletzung (§ 83 Abs 1 StGB: bis 1 Jahr)!
    Zivilrechtlich sind die 20 000 € zu ersetzen (§§ 1295, 1323 ABGB), Schmerzengeld (§ 1325 ABGB)
    steht mangels Körperverletzung nicht zu. -/
theorem abnehmbar_gezielt_teure_prothese :
    let st := pruefeStrafrecht basisAbnehmbar
    let zr := pruefeZivilrecht basisAbnehmbar
    st.sachbeschaedigung = .strafbar126 (.freiheitsstrafeMonate 0 24) ∧
    st.koerperverletzung = .keinTatbestand ∧
    st.gesamtrahmen = .freiheitsstrafeMonate 0 24 ∧
    deliktsart true st.gesamtrahmen = .vergehen ∧
    verjaehrungsfrist false st.gesamtrahmen = some (.jahre 5) ∧
    zr.gesamtErsatzCent = 2000000 ∧
    zr.schmerzengeldZulaessig = false := by
  decide

/-- Zweig 2 — Das Unwissenheits-Paradoxon (Rechtsprechungssatz zu OGH RS0115363 und RS0098852):
    **Frage:** Ein Angreifer will jemanden am Bein verletzen, weiß aber *nicht*, dass es eine
    abnehmbare Prothese (20 000 €) ist, und schlägt nur die Prothese kaputt (das Opfer bleibt
    körperlich unverletzt). Macht er sich wegen Sachbeschädigung oder wegen Körperverletzung
    strafbar — und muss er die Prothese trotzdem bezahlen?
    **Antwort:** Keine Sachbeschädigung, aber **strafbarer Versuch der Körperverletzung**
    (§§ 15, 83 Abs 1 StGB: bis 1 Jahr) und **voller zivilrechtlicher Ersatz** (20 000 €).
    Weil dem Täter der Sachbeschädigungsvorsatz fehlte und fahrlässige Sachbeschädigung nach
    § 7 Abs 1 StGB straflos ist, entfallen §§ 125 und 126 komplett; nach OGH RS0115363 und
    RS0098852 ist der Schlag auf das vermeintlich echte Bein aber ein bloß *relativ* untauglicher
    (strafbarer) Körperverletzungsversuch. -/
theorem unwissenheits_paradoxon :
    let fall := { basisAbnehmbar with schuld := .gezieltAufBeinOhneKenntnis }
    let st := pruefeStrafrecht fall
    let zr := pruefeZivilrecht fall
    st.sachbeschaedigung = .keinTatbestandKeinVorsatz ∧
    st.koerperverletzung = .versuch83 (.freiheitsstrafeMonate 0 12) ∧
    st.echteKonkurrenz28 = false ∧
    st.gesamtrahmen = .freiheitsstrafeMonate 0 12 ∧
    zr.gesamtErsatzCent = 2000000 ∧
    zr.schmerzengeldZulaessig = false := by
  decide

/-- Zweig 3 — Streit und Gerangel (Rechtsprechungssatz zu OGH RS0093212 und § 28 Abs 1 StGB):
    **Frage:** Im Streit schlägt der Angreifer das Opfer (leichte Körperverletzung, 10 Tage
    Heilungsdauer) und dabei geht die abnehmbare Prothese (20 000 €) zu Bruch. Wann treffen
    Körperverletzung und Sachbeschädigung in echter Konkurrenz (§ 28 StGB) zusammen?
    **Antwort:** Ja, sobald Eventualvorsatz auf die Prothese vorliegt (§ 5 Abs 1 StGB, OGH
    RS0093212): Dann konkurrieren § 83 Abs 1 (bis 1 Jahr) und § 126 Abs 1 Z 7 (bis 2 Jahre) echt,
    und nach dem Absorptionsprinzip (§ 28 Abs 1 StGB) bestimmt die schwere Sachbeschädigung den
    Gesamtstrafrahmen (bis 2 Jahre). Ohne Eventualvorsatz auf die Prothese bleibt strafrechtlich
    nur § 83 Abs 1 (bis 1 Jahr) — zivilrechtlich schuldet der Täter in beiden Fällen Prothesenersatz
    und Schmerzengeld. -/
theorem streit_eventualvorsatz_konkurrenz :
    let fallMitEv : ProtheseFall :=
      { basisAbnehmbar with
        schuld := .streitMitEventualvorsatzProthese,
        koerperverletzungEingetreten := true,
        heilungsdauerTage := 10,
        begleitverletzungVorsatz := true,
        heilungskostenCent := 40000,
        schmerzengeldAngemessenCent := 150000 }
    let fallOhneEv := { fallMitEv with schuld := .streitOhneProthesenvorsatz }
    let stMit := pruefeStrafrecht fallMitEv
    let stOhne := pruefeStrafrecht fallOhneEv
    stMit.sachbeschaedigung = .strafbar126 (.freiheitsstrafeMonate 0 24) ∧
    stMit.koerperverletzung = .vollendetVorsatz83 (.freiheitsstrafeMonate 0 12) ∧
    stMit.echteKonkurrenz28 = true ∧
    stMit.gesamtrahmen = .freiheitsstrafeMonate 0 24 ∧
    stOhne.sachbeschaedigung = .keinTatbestandKeinVorsatz ∧
    stOhne.koerperverletzung = .vollendetVorsatz83 (.freiheitsstrafeMonate 0 12) ∧
    stOhne.echteKonkurrenz28 = false ∧
    stOhne.gesamtrahmen = .freiheitsstrafeMonate 0 12 ∧
    (pruefeZivilrecht fallOhneEv).gesamtErsatzCent = 2190000 ∧
    (pruefeZivilrecht fallOhneEv).schmerzengeldZulaessig = true := by
  decide

/-- Zweig 4 — Gezielter Angriff auf günstige Prothese mit unvorhergesehener Sturzverletzung:
    **Frage:** Ein Täter schlägt gezielt nur die abnehmbare Prothese (3 000 €) kaputt, das Opfer
    stürzt dadurch aber unvorhergesehen und verletzt sich leicht fahrlässig. Wann kommt zur
    Sachbeschädigung (§ 125) eine fahrlässige Körperverletzung (§ 88) hinzu?
    **Antwort:** Erst ab dem 15. Tag Heilungsdauer (oder bei schwerer Verletzung). Bei 10 Tagen
    greift der Strafausschließungsgrund des § 88 Abs 2 Z 2 StGB, sodass es strafrechtlich allein bei
    § 125 (bis 6 Monate) bleibt; bei 15 Tagen konkurrieren § 125 (bis 6 Monate) und § 88 Abs 1
    (bis 3 Monate) echt nach § 28 Abs 1 StGB (Gesamtstrafrahmen bis 6 Monate). Zivilrechtlich steht
    in beiden Fällen neben dem Prothesenersatz auch Schmerzengeld (§ 1325 ABGB) zu. -/
theorem sturz_mit_begleitverletzung_88_abs2 :
    let fall10 : ProtheseFall :=
      { basisAbnehmbar with
        protheseWertCent := 300000,
        koerperverletzungEingetreten := true,
        heilungsdauerTage := 10,
        begleitverletzungVorsatz := false,
        schmerzengeldAngemessenCent := 100000 }
    let fall15 := { fall10 with heilungsdauerTage := 15 }
    (pruefeStrafrecht fall10).sachbeschaedigung = .strafbar125 (.freiheitsstrafeMonate 0 6) ∧
    (pruefeStrafrecht fall10).koerperverletzung = .straflosNach88Abs2 ∧
    (pruefeStrafrecht fall10).echteKonkurrenz28 = false ∧
    (pruefeStrafrecht fall15).koerperverletzung = .vollendetFahrlaessig88 (.freiheitsstrafeMonate 0 3) ∧
    (pruefeStrafrecht fall15).echteKonkurrenz28 = true ∧
    (pruefeStrafrecht fall15).gesamtrahmen = .freiheitsstrafeMonate 0 6 ∧
    (pruefeZivilrecht fall10).schmerzengeldZulaessig = true := by
  decide

/-- Zweig 5 — Rein fahrlässiger Unfall an einer abnehmbaren Prothese:
    **Frage:** Ein unachtsamer Radfahrer rammt leicht fahrlässig eine abnehmbare Prothese (12 000 €),
    der Träger bleibt körperlich unverletzt. Droht eine Strafbarkeit — und gibt es Schmerzengeld?
    **Antwort:** Nein zu beidem, aber Ja zum vollen Sachschadenersatz. Wegen § 7 Abs 1 StGB ist die
    fahrlässige Beschädigung einer Sache überhaupt nicht strafbar; zivilrechtlich schuldet der
    Radfahrer nach §§ 1295 Abs 1, 1323 ABGB dennoch die vollen 12 000 €, mangels Körperverletzung
    aber kein Schmerzengeld (§ 1325 ABGB). -/
theorem fahrlassiger_unfall_strafrecht_vs_zivilrecht :
    let fall : ProtheseFall :=
      { basisAbnehmbar with
        schuld := .fahrlaessigLeicht,
        protheseWertCent := 1200000 }
    let st := pruefeStrafrecht fall
    let zr := pruefeZivilrecht fall
    st.sachbeschaedigung = .keinTatbestandKeinVorsatz ∧
    st.koerperverletzung = .keinTatbestand ∧
    st.gesamtrahmen = .straflos ∧
    zr.protheseErsatzCent = 1200000 ∧
    zr.koerperschadenErsatzCent = 0 ∧
    zr.schmerzengeldZulaessig = false := by
  decide

/-- Zweig 6 — Fest implantierte Prothese mit schwerer Dauerfolge (Rechtsprechungssatz zu OGH
    RS0092466 und OGH RS0031108):
    **Frage:** Was gilt, wenn ein vorsätzlicher Tritt eine *fest implantierte* Knie-Endoprothese
    zerstört und dadurch eine schwere Dauerfolge entsteht (z. B. dauerhafte Gehunfähigkeit)?
    **Antwort:** Keine Sachbeschädigung (OGH RS0092466), sondern ein **Verbrechen** nach § 85 Abs 2
    StGB (Freiheitsstrafe 1 bis 10 Jahre, 10 Jahre Verjährung nach § 57 Abs 3 StGB). Zivilrechtlich
    umfasst § 1325 ABGB nach ständiger Rechtsprechung (OGH RS0031108) neben Implantat-, Heilungs-
    und Verdienstentgangskosten sowie Schmerzengeld auch den Ersatz **vermehrter Bedürfnisse**. -/
theorem implantat_dauerfolge_verbrechen_und_vermehrte_beduerfnisse :
    let fall : ProtheseFall :=
      { art := .festImplantiert,
        schuld := .gezieltAufProthese,
        protheseWertCent := 1500000,
        koerperverletzungEingetreten := true,
        heilungsdauerTage := 90,
        anSichSchwer := true,
        schwereDauerfolge := true,
        begleitverletzungVorsatz := true,
        heilungskostenCent := 800000,
        verdienstentgangCent := 1200000,
        vermehrteBeduerfnisseCent := 500000,
        schmerzengeldAngemessenCent := 2500000 }
    let st := pruefeStrafrecht fall
    let zr := pruefeZivilrecht fall
    st.sachbeschaedigung = .keinTatbestandKeinSachobjekt ∧
    st.koerperverletzung = .vollendetDauerfolge85 (.freiheitsstrafeMonate 12 120) ∧
    deliktsart true st.gesamtrahmen = .verbrechen ∧
    verjaehrungsfrist false st.gesamtrahmen = some (.jahre 10) ∧
    zr.koerperschadenErsatzCent = 5000000 ∧
    zr.gesamtErsatzCent = 6500000 ∧
    zr.schmerzengeldZulaessig = true := by
  decide

end AustrianLawLean.Faelle.Prothese
