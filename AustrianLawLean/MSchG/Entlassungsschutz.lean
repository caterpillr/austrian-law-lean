import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entlassungsschutz (§ 12 MSchG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026 (Wortlaut § 12 sowie RS0111954 und RS0122552 erneut
geprüft am 11. Dezember 2026), CC BY 4.0. Mutterschutzgesetz 1979 (MSchG, Gesetzesnummer 10008464) § 12
(`NOR40178134`); zum Vergleich § 10 (`NOR40178133`, siehe `MSchG/Mutterschutz`). Dieses Modul baut auf
`MSchG/Mutterschutz` auf (`Lage`, `inSchutzfrist`, `kuendigung`).

Zitate:
* **§ 12 Abs 1 MSchG:** „Dienstnehmerinnen können während der Schwangerschaft und bis zum Ablauf von vier
  Monaten nach der Entbindung rechtswirksam nur nach vorheriger Zustimmung des Gerichts entlassen werden.
  Ebenso darf eine Entlassung bis zum Ablauf von vier Wochen nach einer erfolgten Fehlgeburt nur nach
  vorheriger Zustimmung des Gerichts erfolgen.“
* **§ 12 Abs 2 MSchG:** „Das Gericht darf die Zustimmung zur Entlassung nur erteilen, wenn die
  Dienstnehmerin 1. die ihr auf Grund des Arbeitsverhältnisses obliegenden Pflichten schuldhaft gröblich
  verletzt, insbesondere wenn sie ohne einen rechtmäßigen Hinderungsgrund während einer den Umständen nach
  erheblichen Zeit die Arbeitsleistung unterläßt; 2. im Dienst untreu ist oder sich in ihrer Tätigkeit ohne
  Wissen des Dienstgebers von dritten Personen unberechtigt Vorteile zuwenden läßt; 3. ein Geschäfts- oder
  Betriebsgeheimnis verrät oder ohne Einwilligung des Dienstgebers ein der Verwendung im Betrieb (Haushalt)
  abträgliches Nebengeschäft betreibt; 4. sich Tätlichkeiten oder erhebliche Ehrverletzungen gegen den
  Dienstgeber, dessen im Betrieb (Haushalt) tätige oder anwesende Familienangehörige oder Dienstnehmer des
  Betriebes (Haushalts) zuschulden kommen läßt; 5. sich einer gerichtlich strafbaren Handlung, die nur
  vorsätzlich begangen werden kann und mit einer mehr als einjährigen Freiheitsstrafe bedroht ist, oder
  einer mit Bereicherungsvorsatz begangenen gerichtlich strafbaren Handlung schuldig macht.“
* **§ 12 Abs 3 MSchG:** „In den Fällen des Abs. 2 Z 1 und 4 ist der durch die Schwangerschaft bzw. durch
  die Entbindung oder Fehlgeburt der Dienstnehmerin bedingte außerordentliche Gemütszustand zu
  berücksichtigen.“
* **§ 12 Abs 4 MSchG:** „In den Fällen des Abs. 2 Z 4 und 5 kann die Entlassung der Dienstnehmerin gegen
  nachträgliche Einholung der Zustimmung des Gerichts ausgesprochen werden. Weist das Gericht die Klage auf
  Zustimmung zur Entlassung ab, so ist die Entlassung rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 6. Dezember 2026 beim Gericht `Justiz`: `ris.py judikatur "MuttSchG §12"` (34 Treffer, alle
Rechtssätze im Wortlaut gelesen; unter dem Kurztitel „MSchG“ liefert das RIS das Markenschutzgesetz, die
Rechtssätze stehen unter dem alten Kurztitel „MuttSchG“) und `"MuttSchG §10"` (62 Treffer). Den
Entscheidungstext von 8ObA19/25i habe ich im RIS im Volltext gelesen.
* **OGH RS0070864:** »Abweichend von dem allgemeinen, außerhalb des besonderen Kündigungsschutzes und
  Entlassungsschutzes geltenden Grundsatz, daß auch eine ungerechtfertigte Entlassung das Arbeitsverhältnis
  beendet, ist eine Entlassung aus anderen als den in § 12 MuttSchG genannten Gründen unwirksam. Das
  Arbeitsverhältnis bleibt aufrecht. (§ 48 ASGG).« (Das Modell kennt nur die Gründe des Abs 2.)
* **OGH RS0070716** (4Ob81/69 u. a.): »Für den Entlassungsschutz nach § 12 MuttSchG ist die objektive
  Tatsache der Schwangerschaft maßgebend; er tritt auch dann ein, wenn die Schwangerschaft dem Dienstgeber
  nicht bekannt war. Die Fristbestimmung des § 10 MuttSchG findet im Fall einer Entlassung keine
  Anwendung.«
* **OGH RS0070878** (4Ob145/61 u. a.): »Alle im § 12 Abs 1 MuttSchG taxativ aufgezählten Entlassungsgründe
  setzen ein Verschulden der Dienstnehmerin voraus.« (Abs 1 meint die Gründe, die heute in Abs 2 stehen.)
* **OGH RS0122552** (9ObA102/06z): »Nach gerichtlicher Genehmigung ist die Entlassung unverzüglich
  auszusprechen. Ein Ausspruch fünf Wochen nach Rechtskraft des Urteils ist verspätet.«
* **OGH RS0101984** (8ObA2003/96h, 8ObS9/08v): siehe Spannungen.
* **OGH RS0111954** (8ObA78/99z, 8ObA306/99d, 8ObA19/25i): siehe Spannungen.
* **OGH RS0131679** (8ObA37/17z): Beruft sich der Dienstgeber auf einen Entlassungsgrund nach Abs 2 Z 4 oder 5 und erhebt er fristgerecht die Zustimmungsklage, kann ihm »die Prüfung dieses Entlassungsgrundes nicht
  dadurch abgeschnitten werden, dass der Dienstnehmer von seinem Wahlrecht Gebrauch macht, die Entlassung
  gegen sich wirken zu lassen«. (Wahlrecht der Dienstnehmerin: nicht modelliert.)

## Spannungen

### Die Klage auf nachträgliche Zustimmung muss „ehebaldigst“ erhoben werden
**Art:** Analogie

**Wortlaut:** § 12 Abs 4 MSchG: „In den Fällen des Abs. 2 Z 4 und 5 kann die Entlassung der Dienstnehmerin
gegen nachträgliche Einholung der Zustimmung des Gerichts ausgesprochen werden.“ (`NOR40178134`) Eine Frist
nennt der Wortlaut nicht.

**Rechtsprechung:** OGH RS0111954 (8ObA78/99z, 8ObA306/99d, 8ObA19/25i): „Die Klage auf nachträgliche
Zustimmung zur Entlassung einer schwangeren Dienstnehmerin ist ehebaldigst einzubringen. Die Rechtsprechung
zur Notwendigkeit der ehebaldigsten Klagseinbringung zu § 122 ArbVG kann daher auf das MuttSchG übertragen
werden (Frist von 14 Tagen zu lang).“ Im Entscheidungstext 8ObA19/25i vom 30. 9. 2025 (Randzahl 7): Ein
bloßes Ersuchen um Rechtsauskunft „kann die nach § 12 Abs 4 MSchG geforderte unverzügliche Klageerhebung
nicht ersetzen“; die Zustimmungsklage vom 11. 11. 2024 war nach der Entlassung vom 3. 10. 2024 verspätet.

**Modell:** Das Modell folgt der Rechtsprechung: `Verfahren.klageUnverzueglich = .nein` macht die Entlassung
rechtsunwirksam (bei `.offen` meldet `entlassung` `unverzueglichkeitOffen`, wenn das Gericht nicht ohnehin
abgewiesen hat). Nach dem bloßen Wortlaut wäre die Zustimmung noch möglich (`entlassungWortlaut`). Der
Unterschied: `verspaetete_klage_ne_wortlaut`. Eine Tagesgrenze nennt der OGH nicht (nur: 14 Tage sind zu
lang), daher ist „unverzüglich“ ein Wertungsfeld (`Wertung`, Voreinstellung `offen`).

### Entlassungsschutz ohne Kenntnis des Dienstgebers, aber mit Mitteilungsobliegenheit
**Art:** Analogie

**Wortlaut:** § 12 Abs 1 MSchG kennt, anders als § 10 Abs 1 („es sei denn, daß dem Dienstgeber die
Schwangerschaft beziehungsweise Entbindung nicht bekannt ist“), keine Ausnahme für den Fall, dass der
Dienstgeber von der Schwangerschaft nichts weiß (`NOR40178134`, `NOR40178133`). Eine Mitteilungsfrist wie in
§ 10 Abs 2 gibt es in § 12 nicht.

**Rechtsprechung:** OGH RS0070716: „[…] er tritt auch dann ein, wenn die Schwangerschaft dem Dienstgeber
nicht bekannt war.“ Dagegen OGH RS0101984 (8ObA2003/96h, 8ObS9/08v): „Die entlassene Arbeitnehmerin trifft,
sofern ihre Schwangerschaft (Entbindung) dem Arbeitgeber nicht schon bekannt ist, eine
Mitteilungsobliegenheit analog zu § 10 Abs 2 MuttSchG.“ Im Entscheidungstext 8ObA2003/96h (im RIS im
Volltext gelesen) begründet der OGH die Analogie mit der Angleichung des Bestandschutzes und folgert, die
Arbeitnehmerin „ist nicht verpflichtet, sofort zu reagieren, sondern kann 5 Arbeitstage zuwarten“; die
Obliegenheit soll die Haftung des Arbeitgebers „für eine unwirksame Entlassungserklärung“ einschränken. Die
Entlassung einer Schwangeren, von der der Dienstgeber nichts wusste und die sich nicht binnen fünf
Arbeitstagen meldet, ist danach nicht rechtsunwirksam.

**Modell:** Das Modell folgt der Rechtsprechung: `Verfahren.kenntnis` und `Verfahren.nachgemeldet` wie bei
`Mutterschutz.kuendigung`; ohne Kenntnis und ohne Meldung binnen fünf Arbeitstagen gilt kein Entlassungsschutz
(`Entlassung.wirksamOhneKenntnis`). Nach einer Fehlgeburt gibt es die Ausnahme nicht (der Rechtssatz nennt nur
Schwangerschaft und Entbindung). Dass der Entlassungsschutz in diesem Fall ohne die Mitteilung entfällt, ist
die Rechtsfolge, die der Entscheidungstext zieht; im Rechtssatz steht sie nicht. Nach dem bloßen Wortlaut
(`entlassungWortlaut`) schützte § 12 immer: Unterschied `unwissender_dienstgeber`.

## Befunde

* **Entlassung nur mit Zustimmung (`entlassung_ohne_zustimmung_z1_3_unwirksam`):** In der Schwangerschaft,
  bis vier Monate nach der Entbindung und vier Wochen nach einer Fehlgeburt ist eine Entlassung wegen
  Pflichtverletzung (Z 1), Untreue (Z 2) oder Geheimnisverrats und Nebengeschäfts (Z 3) ohne vorherige
  Zustimmung des Gerichts rechtsunwirksam. Nur bei Tätlichkeiten (Z 4) und Straftaten (Z 5) darf der
  Dienstgeber zuerst entlassen und die Zustimmung nachträglich einholen (Abs 4; `schwebend_bei_z4`,
  `abweisung_macht_unwirksam`).
* **Ohne Grund nie wirksam (`ohne_grund_nie_wirksam`):** Ohne einen der fünf Gründe darf das Gericht nicht
  zustimmen; die Entlassung ist in der Schutzfrist nie wirksam (auch nicht mit vorgeblicher Zustimmung).
* **Kenntnis zählt wie bei der Kündigung (`unwissender_dienstgeber`):** Wusste der Dienstgeber nichts von
  der Schwangerschaft und wird sie nicht binnen fünf Arbeitstagen nach der Entlassung mitgeteilt, ist die
  Entlassung wirksam; wird sie mitgeteilt, gilt der volle Schutz (OGH RS0101984 analog § 10 Abs 2; RS0070716:
  auf die Kenntnis allein kommt es nicht an).
* **Verspätete Klage (`verspaetete_klage_unwirksam`):** Wer nach einer Entlassung wegen Z 4 oder Z 5 die
  Zustimmungsklage nicht unverzüglich erhebt, dessen Entlassung ist rechtsunwirksam (OGH RS0111954).
* **Dieselbe Schutzfrist wie bei der Kündigung (`gleiche_schutzfrist`):** Der Entlassungsschutz gilt in
  denselben Lagen wie der Kündigungsschutz nach § 10 Abs 1 und 1a (`Mutterschutz.inSchutzfrist`).

**Annahmen:** Das Gericht stimmt nur zu, wenn ein Grund nach Abs 2 vorliegt; ob er vorliegt, ist ein
Parameter (`Grund`). Die Entscheidung des Gerichts (`vorherZustimmung`, `nachtraeglich`) ist Eingabe; das
Modell sagt nicht, wie das Gericht entscheidet. Die Schutzfrist rechnet wie `Mutterschutz.inSchutzfrist`
(abgelaufene Monatsfristen nach § 902 Abs 2 ABGB); zum letzten Tag siehe `Schutzfristen.grenztag_stimmt`.

## Wertungen (AP 177)

Die beiden Unverzüglichkeitsfelder in `Verfahren` (früher beide `Bool := true`, eine stille Annahme der
Rechtzeitigkeit) sind jetzt `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit Voreinstellung
`offen`:
* `Verfahren.klageUnverzueglich` (OGH RS0111954: „Die Klage auf nachträgliche Zustimmung zur Entlassung
  einer schwangeren Dienstnehmerin ist ehebaldigst einzubringen“).
* `Verfahren.entlassungUnverzueglich` (OGH RS0122552: „Nach gerichtlicher Genehmigung ist die Entlassung
  unverzüglich auszusprechen“).

Die festen gesetzlichen Hürden (außerhalb der Schutzfrist, fehlende Kenntnis ohne fristgerechte
Nachmeldung außer nach Fehlgeburt, kein Grund nach Abs 2, fehlende vorherige Zustimmung bei Z 1 bis 3)
schlagen offene Wertungen; im Zweig der nachträglichen Zustimmung schlägt eine Klageabweisung nach Abs 4
Satz 2 ein offenes `klageUnverzueglich` (nicht aber ein offenes `entlassungUnverzueglich` im Zweig der
vorherigen Zustimmung). Hängt die Wirksamkeit an
einer offenen Unverzüglichkeitswertung, liefert `entlassung` den eigenen Offen-Ausgang
`unverzueglichkeitOffen` (`entlassung_mono`, `entlassung_bestimmt_bleibt`,
`entlassungWortlaut_bestimmt_bleibt`, `vorherige_zustimmung_offen_nie_wirksam`,
`klage_offen_nie_nachtraeglich_wirksam_oder_schwebend`).

**Verbleibende `Bool`-Felder und ihre Einordnung:**
* `Verfahren.vorherZustimmung : Bool := false` (Verfahrensparameter zu § 12 Abs 1; Voreinstellung `false`
  = streng gegen den Dienstgeber, keine vorherige gerichtliche Zustimmung angenommen).
* `Verfahren.kenntnis : Bool := true` (Tatsachenparameter zu OGH RS0101984; Voreinstellung `true` = streng
  zugunsten des Entlassungsschutzes, Kenntnis des Dienstgebers angenommen).
* `Verfahren.nachgemeldet : Bool := true` (Tatsachen- und Fristparameter zu OGH RS0101984 analog § 10 Abs 2,
  fünf Arbeitstage; Voreinstellung `true` = streng zugunsten des Entlassungsschutzes, fristgerechte
  Mitteilung angenommen).
* Ferner `Verfahren.nachtraeglich : Option Bool := none` (Verfahrensparameter zu § 12 Abs 4; `none` = Klage
  anhängig).

## Nicht modelliert

@nicht-modelliert 10008464/p12/abs3: Berücksichtigung des Gemütszustands bei Z 1 und 4; die Abwägung bleibt beim Gericht.

* Die inhaltliche Beurteilung, ob Zustimmungsklage („ehebaldigst“, RS0111954) oder Entlassungsausspruch
  („unverzüglich“, RS0122552) rechtzeitig waren (Wertungsfelder, vom Aufrufer zu entscheiden).
* Die Prüfung der Gründe im Einzelnen (OGH RS0070871: Z 1 wie § 27 Z 4 AngG; RS0070869: Untreue ohne
  Schaden; RS0070888: keine „Vertrauensunwürdigkeit“), der Gemütszustand nach Abs 3 (RS0070918: keine
  Prüfung von Amts wegen).
* Das Wahlrecht der Dienstnehmerin, die Entlassung gegen sich wirken zu lassen (RS0070860, RS0070823,
  RS0131679), und die daraus folgenden Ersatzansprüche; 
* Der Entlassungsschutz bei Karenz und Teilzeit (§§ 15, 15n: siehe `MSchG/KarenzSchutz`), befristete Dienstverhältnisse (§ 10a), freie
  Dienstnehmerinnen (§ 10 Abs 8), die Entlassung durch die Dienstnehmerin (Austritt) und die einvernehmliche
  Auflösung (§ 10 Abs 7).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 MSchG, OGH RS0070716, RS0111954, RS0122552, RS0101984 (Spannungen: Klagefrist, Mitteilungsobliegenheit) | `entlassung_ohne_zustimmung_z1_3_unwirksam`, `ohne_grund_nie_wirksam`, `verspaetete_klage_unwirksam`, `unwissender_dienstgeber`, `entlassung_bestimmt_bleibt`, `entlassungWortlaut_bestimmt_bleibt`, `vorherige_zustimmung_offen_nie_wirksam`, `klage_offen_nie_nachtraeglich_wirksam_oder_schwebend` (verbleibende `Bool`-Voreinstellungen: Verfahrensparameter `MSchG.Entlassungsschutz.Verfahren.vorherZustimmung` `false` = streng gegen den Dienstgeber; Tatsachen- bzw. Fristparameter `MSchG.Entlassungsschutz.Verfahren.kenntnis` und `MSchG.Entlassungsschutz.Verfahren.nachgemeldet` `true` = streng zugunsten des Entlassungsschutzes)

namespace AustrianLawLean.MSchG.Entlassungsschutz

open Mutterschutz (Lage inSchutzfrist)

/-- Der Entlassungsgrund, auf den sich der Dienstgeber stützt (§ 12 Abs 2 Z 1 bis 5); `keiner` für jeden
    anderen Anlass (OGH RS0070864: Die Entlassung aus anderen Gründen ist unwirksam). -/
inductive Grund where
  /-- Z 1: schuldhafte gröbliche Pflichtverletzung. -/
  | pflichtverletzung
  /-- Z 2: Untreue im Dienst. -/
  | untreue
  /-- Z 3: Verrat von Geschäftsgeheimnissen oder abträgliches Nebengeschäft. -/
  | geheimnisverrat
  /-- Z 4: Tätlichkeiten oder erhebliche Ehrverletzungen. -/
  | taetlichkeit
  /-- Z 5: gerichtlich strafbare Handlung der genannten Art. -/
  | straftat
  /-- Kein Grund nach Abs 2. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Das Gericht darf nur bei einem der fünf Gründe zustimmen.
    @key 10008464/p12/abs2/satz1
    @key 10008464/p12/abs2/z1
    @key 10008464/p12/abs2/z2
    @key 10008464/p12/abs2/z3
    @key 10008464/p12/abs2/z4
    @key 10008464/p12/abs2/z5 -/
def zustimmungErteilbar : Grund → Bool
  | .keiner => false
  | _ => true

/-- § 12 Abs 4 Satz 1: Nur bei Z 4 und Z 5 darf zuerst entlassen und die Zustimmung nachträglich
    eingeholt werden.
    @key 10008464/p12/abs4/satz1 -/
def nachtraeglichMoeglich : Grund → Bool
  | .taetlichkeit => true
  | .straftat => true
  | _ => false

/-- Verfahrensstand der Klage auf nachträgliche Zustimmung zur Entlassung (§ 12 Abs 4 MSchG). -/
inductive NachtraeglicheZustimmung where
  /-- Die Klage auf nachträgliche Zustimmung ist anhängig. -/
  | anhaengig
  /-- Das Gericht hat nachträglich zugestimmt. -/
  | zugestimmt
  /-- Das Gericht hat die Klage auf nachträgliche Zustimmung abgewiesen (Zustimmung verweigert). -/
  | verweigert
  deriving DecidableEq, Repr

/-- Wie das gerichtliche Verfahren steht (Eingabe). Die beiden Unverzüglichkeitswertungen
    (`klageUnverzueglich`, `entlassungUnverzueglich`) haben den Typ `Grundlagen.Wertung.Wertung` mit
    Voreinstellung `offen`. -/
structure Verfahren where
  /-- Das Gericht hat der Entlassung vorher zugestimmt (Abs 1; Verfahrensparameter, Voreinstellung
      `false` = streng gegen den Dienstgeber). -/
  vorherZustimmung : Bool := false
  /-- Nach Abs 4: Verfahrensstand der Klage auf nachträgliche Zustimmung (`anhaengig`, `zugestimmt`
      oder `verweigert`; Verfahrensparameter). -/
  nachtraeglich : NachtraeglicheZustimmung := .anhaengig
  /-- Die Zustimmungsklage wurde unverzüglich („ehebaldigst“) erhoben (OGH RS0111954; Wertung,
      Voreinstellung `offen`). -/
  klageUnverzueglich : Grundlagen.Wertung.Wertung := .offen
  /-- Nach vorheriger Zustimmung wurde die Entlassung unverzüglich ausgesprochen (OGH RS0122552; Wertung,
      Voreinstellung `offen`). -/
  entlassungUnverzueglich : Grundlagen.Wertung.Wertung := .offen
  /-- Dem Dienstgeber ist die Schwangerschaft bzw. Entbindung bekannt (OGH RS0101984; Tatsachenparameter,
      Voreinstellung `true` = streng zugunsten des Entlassungsschutzes). -/
  kenntnis : Bool := true
  /-- Die Schwangerschaft bzw. Entbindung wurde binnen fünf Arbeitstagen nach Ausspruch der Entlassung
      mitgeteilt (OGH RS0101984, analog § 10 Abs 2; Tatsachen- und Fristparameter, Voreinstellung `true` =
      streng zugunsten des Entlassungsschutzes). -/
  nachgemeldet : Bool := true
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Verfahren`: `v'` verfeinert `v`, wenn `klageUnverzueglich` und
    `entlassungUnverzueglich` verfeinert werden und alle übrigen Felder gleich bleiben. -/
def Verfahren.Verfeinert (v v' : Verfahren) : Prop :=
  v.vorherZustimmung = v'.vorherZustimmung ∧
  v.nachtraeglich = v'.nachtraeglich ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.klageUnverzueglich v'.klageUnverzueglich ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.entlassungUnverzueglich v'.entlassungUnverzueglich ∧
  v.kenntnis = v'.kenntnis ∧
  v.nachgemeldet = v'.nachgemeldet

/-- Ob die Lage eine Fehlgeburt ist (dann ohne die Kenntnis-Ausnahme, wie § 10 Abs 1a). -/
def istFehlgeburt : Lage → Bool
  | .nachFehlgeburt _ => true
  | _ => false

/-- Folge einer Entlassung durch den Dienstgeber nach § 12 MSchG. -/
inductive Entlassung where
  /-- Kein Entlassungsschutz nach § 12: andere Beschränkungen bleiben unberücksichtigt. -/
  | keinSonderschutz
  /-- Rechtsunwirksam (Abs 1, 4 Satz 2; OGH RS0070864). -/
  | rechtsunwirksam
  /-- Rechtswirksam, weil das Gericht vorher zugestimmt hat und die Entlassung unverzüglich ausgesprochen
      wurde (Abs 1). -/
  | wirksamMitVorherigerZustimmung
  /-- Rechtswirksam, weil der Dienstgeber nichts wusste und die Mitteilung nicht binnen fünf Arbeitstagen
      folgte (OGH RS0101984); andere Beschränkungen bleiben unberücksichtigt. -/
  | wirksamOhneKenntnis
  /-- Schwebend: Entlassung nach Abs 4 ausgesprochen, die Klage auf nachträgliche Zustimmung ist
      anhängig. -/
  | schwebend
  /-- Rechtswirksam, weil das Gericht nachträglich zugestimmt hat (Abs 4). -/
  | wirksamMitNachtraeglicherZustimmung
  /-- OGH RS0122552, RS0111954: Keine feste gesetzliche Hürde greift, aber die maßgebliche
      Unverzüglichkeitswertung (`entlassungUnverzueglich` oder `klageUnverzueglich`) ist offen; die
      Wirksamkeit ist nicht entschieden (AP 177). -/
  | unverzueglichkeitOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Entlassung`: `unverzueglichkeitOffen` liegt unterhalb jedes Ergebnisses. -/
def Entlassung.Verfeinert (e e' : Entlassung) : Prop :=
  e = .unverzueglichkeitOffen ∨ e = e'

/-- Hilfsfunktion für den Zweig der nachträglichen Zustimmung (§ 12 Abs 4 mit OGH RS0111954). Eine
    Klageabweisung (`NachtraeglicheZustimmung.verweigert`) schlägt ein offenes `klageUnverzueglich`. -/
private def entlassungNachtraeglich (grund : Grund) (v : Verfahren) : Entlassung :=
  if nachtraeglichMoeglich grund then
    match v.nachtraeglich with
    | .verweigert => .rechtsunwirksam
    | .anhaengig =>
        match v.klageUnverzueglich with
        | .ja => .schwebend
        | .nein => .rechtsunwirksam
        | .offen => .unverzueglichkeitOffen
    | .zugestimmt =>
        match v.klageUnverzueglich with
        | .ja => .wirksamMitNachtraeglicherZustimmung
        | .nein => .rechtsunwirksam
        | .offen => .unverzueglichkeitOffen
  else .rechtsunwirksam

/-- § 12 Abs 1 bis 4 MSchG mit OGH RS0111954 (Klage ehebaldigst) und RS0122552 (Entlassung nach der
    Zustimmung unverzüglich). `lage` wie bei der Kündigung (`Mutterschutz.Lage`); ohne Kenntnis des
    Dienstgebers und ohne Meldung binnen fünf Arbeitstagen gilt kein Schutz (OGH RS0101984); nach einer
    Fehlgeburt zählt die Kenntnis nicht. Die vorgelagerten festen Hürden (Schutzfrist, Kenntnis/Nachmeldung,
    Entlassungsgrund, fehlende vorherige Zustimmung bei Z 1 bis 3) schlagen offene Unverzüglichkeitswertungen;
    im Zweig der nachträglichen Zustimmung schlägt zudem die Klageabweisung (`nachtraeglich = .verweigert`,
    Abs 4 Satz 2) ein offenes `klageUnverzueglich` (nicht aber ein offenes `entlassungUnverzueglich` bei
    erteilter vorheriger Zustimmung).
    @key 10008464/p12/abs1/satz1
    @key 10008464/p12/abs1/satz2
    @key 10008464/p12/abs4/satz2 -/
def entlassung (lage : Lage) (grund : Grund) (v : Verfahren) : Entlassung :=
  if !inSchutzfrist lage then .keinSonderschutz
  else if !(istFehlgeburt lage || v.kenntnis || v.nachgemeldet) then .wirksamOhneKenntnis
  else if v.vorherZustimmung && zustimmungErteilbar grund then
    match v.entlassungUnverzueglich with
    | .ja => .wirksamMitVorherigerZustimmung
    | .offen => .unverzueglichkeitOffen
    | .nein => entlassungNachtraeglich grund v
  else entlassungNachtraeglich grund v

/-- Dasselbe nach dem bloßen Wortlaut ohne das Erfordernis, die Klage ehebaldigst zu erheben (RS0111954),
    und ohne die Mitteilungsobliegenheit (RS0101984). Das Erfordernis der unverzüglichen Entlassung nach
    vorheriger Zustimmung (`entlassungUnverzueglich`, OGH RS0122552 — nicht im Wortlaut des § 12) bleibt
    hier unverändert erhalten; bleibt dieses Feld auf der Voreinstellung `.offen` (etwa bei
    `{ vorherZustimmung := true }`), liefert auch `entlassungWortlaut` `unverzueglichkeitOffen`. -/
def entlassungWortlaut (lage : Lage) (grund : Grund) (v : Verfahren) : Entlassung :=
  entlassung lage grund { v with klageUnverzueglich := .ja, kenntnis := true }

/-! ## Sätze -/

/-- **Satz (Monotonie von `entlassung`, AP 177):** Verfeinerung der Unverzüglichkeitswertungen verfeinert
    das Ergebnis von `entlassung`. -/
theorem entlassung_mono (l : Lage) (g : Grund) {v v' : Verfahren} (h : v.Verfeinert v') :
    (entlassung l g v).Verfeinert (entlassung l g v') := by
  obtain ⟨hvz, hn, hk, he, hke, hnm⟩ := h
  have hnach : (entlassungNachtraeglich g v).Verfeinert (entlassungNachtraeglich g v') := by
    unfold entlassungNachtraeglich Entlassung.Verfeinert
    rw [← hn]
    by_cases hm : nachtraeglichMoeglich g = true
    · simp only [hm, ↓reduceIte]
      cases v.nachtraeglich with
      | anhaengig =>
        cases hk with
        | inl ho => simp [ho]
        | inr heq => simp [heq]
      | verweigert => simp
      | zugestimmt =>
        cases hk with
        | inl ho => simp [ho]
        | inr heq => simp [heq]
    · simp [hm]
  unfold entlassung Entlassung.Verfeinert
  rw [← hvz, ← hke, ← hnm]
  cases h1 : inSchutzfrist l
  · simp
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    cases h2 : (istFehlgeburt l || v.kenntnis || v.nachgemeldet)
    · simp
    · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      cases h3 : (v.vorherZustimmung && zustimmungErteilbar g)
      · simp only [Bool.false_eq_true, ↓reduceIte]
        exact hnach
      · simp only [↓reduceIte]
        cases he with
        | inl ho => simp [ho]
        | inr heq =>
          rw [← heq]
          cases v.entlassungUnverzueglich with
          | ja => simp
          | offen => simp
          | nein => exact hnach

/-- **Satz (bestimmt bleibt bestimmt, `entlassung`, AP 177):** Steht das Ergebnis fest (nicht
    `unverzueglichkeitOffen`), bleibt es bei jeder Verfeinerung der Wertungen gleich. -/
theorem entlassung_bestimmt_bleibt (l : Lage) (g : Grund) {v v' : Verfahren} (h : v.Verfeinert v')
    (hb : entlassung l g v ≠ .unverzueglichkeitOffen) : entlassung l g v' = entlassung l g v := by
  rcases entlassung_mono l g h with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (bestimmt bleibt bestimmt, `entlassungWortlaut`, AP 177).** -/
theorem entlassungWortlaut_bestimmt_bleibt (l : Lage) (g : Grund) {v v' : Verfahren}
    (h : v.Verfeinert v') (hb : entlassungWortlaut l g v ≠ .unverzueglichkeitOffen) :
    entlassungWortlaut l g v' = entlassungWortlaut l g v := by
  obtain ⟨hvz, hn, _, he, _, hnm⟩ := h
  exact entlassung_bestimmt_bleibt l g
    ⟨hvz, hn, Grundlagen.Wertung.Wertung.verfeinert_refl _, he, rfl, hnm⟩ hb

/-- **Satz (offene Entlassungsunverzüglichkeit ergibt nie `wirksamMitVorherigerZustimmung`, AP 177).** -/
theorem vorherige_zustimmung_offen_nie_wirksam (l : Lage) (g : Grund) (v : Verfahren)
    (ho : v.entlassungUnverzueglich = .offen) :
    entlassung l g v ≠ .wirksamMitVorherigerZustimmung := by
  unfold entlassung entlassungNachtraeglich
  rw [ho]
  split; · simp
  split; · simp
  split; · simp
  split
  · cases v.nachtraeglich with
    | anhaengig => cases v.klageUnverzueglich <;> simp
    | zugestimmt => cases v.klageUnverzueglich <;> simp
    | verweigert => simp
  · simp

/-- **Satz (offene Klageunverzüglichkeit ergibt nie `wirksamMitNachtraeglicherZustimmung` oder
    `schwebend`, AP 177).** -/
theorem klage_offen_nie_nachtraeglich_wirksam_oder_schwebend (l : Lage) (g : Grund) (v : Verfahren)
    (ho : v.klageUnverzueglich = .offen) :
    entlassung l g v ≠ .wirksamMitNachtraeglicherZustimmung ∧ entlassung l g v ≠ .schwebend := by
  have hnach : entlassungNachtraeglich g v ≠ .wirksamMitNachtraeglicherZustimmung ∧
      entlassungNachtraeglich g v ≠ .schwebend := by
    unfold entlassungNachtraeglich
    rw [ho]
    split
    · cases v.nachtraeglich with
      | anhaengig => simp
      | zugestimmt => simp
      | verweigert => simp
    · simp
  unfold entlassung
  split; · simp
  split; · simp
  split
  · cases v.entlassungUnverzueglich <;> simp [hnach]
  · exact hnach

/-- Befund (Abs 1, 4): In der Schutzfrist ist eine Entlassung wegen Z 1, 2 oder 3 ohne vorherige
    Zustimmung des Gerichts rechtsunwirksam. -/
theorem entlassung_ohne_zustimmung_z1_3_unwirksam (l : Lage) (g : Grund) (v : Verfahren)
    (hl : inSchutzfrist l = true) (hg : g = .pflichtverletzung ∨ g = .untreue ∨ g = .geheimnisverrat)
    (hv : v.vorherZustimmung = false) (hk : v.kenntnis = true) : entlassung l g v = .rechtsunwirksam := by
  rcases hg with rfl | rfl | rfl <;>
    simp [entlassung, entlassungNachtraeglich, nachtraeglichMoeglich, hl, hv, hk]

/-- Befund (Abs 2): Ohne einen der Gründe des Abs 2 ist die Entlassung in der Schutzfrist rechtsunwirksam,
    auch wenn eine „Zustimmung“ behauptet wird (das Gericht darf sie nicht erteilen). -/
theorem ohne_grund_nie_wirksam (l : Lage) (v : Verfahren) (hl : inSchutzfrist l = true)
    (hk : v.kenntnis = true) : entlassung l .keiner v = .rechtsunwirksam := by
  simp [entlassung, entlassungNachtraeglich, zustimmungErteilbar, nachtraeglichMoeglich, hl, hk]

/-- Befund (Abs 4): Entlassung wegen Tätlichkeit mit rechtzeitiger Klage auf nachträgliche Zustimmung
    (Annahme: `klageUnverzueglich := .ja`) ist in der Schwebe, solange nicht entschieden ist. -/
theorem schwebend_bei_z4 (l : Lage) (hl : inSchutzfrist l = true) :
    entlassung l .taetlichkeit { nachtraeglich := .anhaengig, klageUnverzueglich := .ja } = .schwebend := by
  simp [entlassung, entlassungNachtraeglich, nachtraeglichMoeglich, zustimmungErteilbar, hl]

/-- Befund (Abs 4 Satz 2): Weist das Gericht die Klage ab, ist die Entlassung rechtsunwirksam (auch bei
    offener Klageunverzüglichkeit). -/
theorem abweisung_macht_unwirksam (l : Lage) (g : Grund) (hl : inSchutzfrist l = true) :
    entlassung l g { nachtraeglich := .verweigert } = .rechtsunwirksam := by
  cases g <;> simp [entlassung, entlassungNachtraeglich, nachtraeglichMoeglich, zustimmungErteilbar, hl]

/-- Befund (OGH RS0111954): Wird die Zustimmungsklage nicht unverzüglich erhoben (`nein`), ist die
    Entlassung rechtsunwirksam, auch wenn das Gericht später zustimmen würde. -/
theorem verspaetete_klage_unwirksam (l : Lage) (g : Grund) (hl : inSchutzfrist l = true) :
    entlassung l g { klageUnverzueglich := .nein } = .rechtsunwirksam := by
  cases g <;> simp [entlassung, entlassungNachtraeglich, nachtraeglichMoeglich, hl]

/-- Befund (Wortlaut gegen Rechtsprechung): Zustimmungsklage verspätet (`nein`), Gericht stimmt zu. Nach
    dem bloßen Wortlaut wäre die Entlassung wirksam, nach OGH RS0111954 ist sie unwirksam. -/
theorem verspaetete_klage_ne_wortlaut :
    entlassungWortlaut .schwanger .taetlichkeit
        { nachtraeglich := .zugestimmt, klageUnverzueglich := .nein } = .wirksamMitNachtraeglicherZustimmung ∧
    entlassung .schwanger .taetlichkeit
        { nachtraeglich := .zugestimmt, klageUnverzueglich := .nein } = .rechtsunwirksam := by
  decide

/-- Befund (OGH RS0101984, RS0070716): Ein Dienstgeber, der von der Schwangerschaft nichts weiß, kann
    wirksam kündigen und entlassen, solange die Schwangerschaft nicht binnen fünf Arbeitstagen mitgeteilt
    wird; wird sie mitgeteilt, ist beides rechtsunwirksam. Nach dem bloßen Wortlaut schützte § 12 auch
    ohne Mitteilung. -/
theorem unwissender_dienstgeber :
    Mutterschutz.kuendigung .schwanger false false false = .wirksamOhneKenntnis ∧
    entlassung .schwanger .keiner { kenntnis := false, nachgemeldet := false } = .wirksamOhneKenntnis ∧
    entlassung .schwanger .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .wirksamOhneKenntnis ∧
    entlassung .schwanger .pflichtverletzung { kenntnis := false } = .rechtsunwirksam ∧
    entlassungWortlaut .schwanger .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .rechtsunwirksam := by
  decide

/-- Befund (Abs 1 und RS0101984): Nach einer Fehlgeburt gilt der Schutz auch ohne Kenntnis. -/
theorem fehlgeburt_ohne_kenntnis_geschuetzt (n : Nat) (h : n < 4) :
    entlassung (.nachFehlgeburt n) .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .rechtsunwirksam := by
  simp [entlassung, entlassungNachtraeglich, istFehlgeburt, inSchutzfrist, h, nachtraeglichMoeglich]

/-- Befund: Der Entlassungsschutz gilt in denselben Lagen wie der Kündigungsschutz: schwanger, unter
    vier Monate nach der Entbindung, unter vier Wochen nach der Fehlgeburt. -/
theorem gleiche_schutzfrist (l : Lage) :
    (entlassung l .keiner {} = .keinSonderschutz ↔ inSchutzfrist l = false) := by
  cases h : inSchutzfrist l <;>
    simp [entlassung, entlassungNachtraeglich, nachtraeglichMoeglich, zustimmungErteilbar, h]

/-! ## Beispiele (Nicht-Leerheit): jeder Ausgang kommt vor -/

example :
    entlassung .sonst .pflichtverletzung {} = .keinSonderschutz ∧
    entlassung (.nachEntbindung 4) .straftat {} = .keinSonderschutz ∧
    entlassung (.nachEntbindung 3) .pflichtverletzung {} = .rechtsunwirksam ∧
    entlassung (.nachEntbindung 3) .untreue
      { vorherZustimmung := true, entlassungUnverzueglich := .ja } = .wirksamMitVorherigerZustimmung ∧
    entlassung (.nachEntbindung 3) .untreue
      { vorherZustimmung := true } = .unverzueglichkeitOffen ∧
    entlassung (.nachEntbindung 3) .untreue
      { vorherZustimmung := true, entlassungUnverzueglich := .nein } = .rechtsunwirksam ∧
    entlassung .schwanger .taetlichkeit { klageUnverzueglich := .ja } = .schwebend ∧
    entlassung .schwanger .taetlichkeit {} = .unverzueglichkeitOffen ∧
    entlassung .schwanger .straftat
      { nachtraeglich := .zugestimmt, klageUnverzueglich := .ja } = .wirksamMitNachtraeglicherZustimmung ∧
    entlassung .schwanger .straftat
      { nachtraeglich := .zugestimmt } = .unverzueglichkeitOffen ∧
    entlassung .schwanger .straftat { nachtraeglich := .verweigert } = .rechtsunwirksam ∧
    entlassung (.nachFehlgeburt 3) .geheimnisverrat {} = .rechtsunwirksam ∧
    entlassung (.nachFehlgeburt 4) .geheimnisverrat {} = .keinSonderschutz ∧
    zustimmungErteilbar .keiner = false ∧ zustimmungErteilbar .taetlichkeit = true ∧
    nachtraeglichMoeglich .taetlichkeit = true ∧ nachtraeglichMoeglich .pflichtverletzung = false := by
  decide

/-- Nicht-Leerheit von `entlassung_bestimmt_bleibt`, `entlassungWortlaut_bestimmt_bleibt`,
    `vorherige_zustimmung_offen_nie_wirksam` und `klage_offen_nie_nachtraeglich_wirksam_oder_schwebend`. -/
example :
    let v : Verfahren := { nachtraeglich := .verweigert }
    let v' : Verfahren := { v with klageUnverzueglich := .ja, entlassungUnverzueglich := .ja }
    entlassung .schwanger .taetlichkeit v' = entlassung .schwanger .taetlichkeit v :=
  entlassung_bestimmt_bleibt .schwanger .taetlichkeit
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl⟩ (by decide)

example :
    entlassung .schwanger .untreue { vorherZustimmung := true } ≠ .wirksamMitVorherigerZustimmung ∧
    (entlassung .schwanger .taetlichkeit {} ≠ .wirksamMitNachtraeglicherZustimmung ∧
     entlassung .schwanger .taetlichkeit {} ≠ .schwebend) :=
  ⟨vorherige_zustimmung_offen_nie_wirksam .schwanger .untreue _ rfl,
   klage_offen_nie_nachtraeglich_wirksam_oder_schwebend .schwanger .taetlichkeit _ rfl⟩

end AustrianLawLean.MSchG.Entlassungsschutz
