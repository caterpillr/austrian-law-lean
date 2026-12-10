import AustrianLawLean.StPO.Diversion
import AustrianLawLean.Grundlagen.Wertung

/-!
# Festnahme und Untersuchungshaft (§§ 170, 173, 174, 175 StPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Strafprozeßordnung 1975
(Gesetzesnummer 10002326): § 170 (`NOR40258338`), § 173 (`NOR40281254`), § 174 (`NOR40267187`),
§ 175 (`NOR40189439`).

Zitate:
* **§ 170 Abs 1 StPO:** „Die Festnahme einer Person, die der Begehung einer strafbaren Handlung
  verdächtig ist, ist zulässig, 1. wenn sie auf frischer Tat betreten oder unmittelbar danach
  entweder glaubwürdig der Tatbegehung beschuldigt oder mit Gegenständen betreten wird, die auf ihre
  Beteiligung an der Tat hinweisen, 2. wenn sie flüchtig ist oder sich verborgen hält oder wenn auf
  Grund bestimmter Tatsachen die Gefahr besteht, sie werde flüchten oder sich verborgen halten, 3.
  wenn sie Zeugen, Sachverständige oder Mitbeschuldigte zu beeinflussen, Spuren der Tat zu
  beseitigen oder sonst die Ermittlung der Wahrheit zu erschweren versucht hat oder auf Grund
  bestimmter Tatsachen die Gefahr besteht, sie werde dies versuchen, 4. wenn die Person einer mit
  mehr als sechs Monaten Freiheitsstrafe bedrohten Tat verdächtig und auf Grund bestimmter
  Tatsachen anzunehmen ist, sie werde eine eben solche, gegen dasselbe Rechtsgut gerichtete Tat
  begehen, oder die ihr angelastete versuchte oder angedrohte Tat (§ 74 Abs. 1 Z 5 StGB)
  ausführen.“
* **§ 170 Abs 2 und 3 StPO:** „Wenn es sich um ein Verbrechen handelt, bei dem nach dem Gesetz auf
  mindestens zehnjährige Freiheitsstrafe zu erkennen ist, muss die Festnahme angeordnet werden, es
  sei denn, dass auf Grund bestimmter Tatsachen anzunehmen ist, das Vorliegen aller im Abs. 1 Z 2
  bis 4 angeführten Haftgründe sei auszuschließen. (3) Festnahme und Anhaltung sind nicht zulässig,
  soweit sie zur Bedeutung der Sache außer Verhältnis stehen (§ 5).“
* **§ 173 Abs 1 StPO:** „Verhängung und Fortsetzung der Untersuchungshaft sind nur auf Antrag der
  Staatsanwaltschaft und nur dann zulässig, wenn der Beschuldigte einer bestimmten Straftat
  dringend verdächtig, vom Gericht zur Sache und zu den Voraussetzungen der Untersuchungshaft
  vernommen worden ist und einer der im Abs. 2 angeführten Haftgründe vorliegt. Von der Vernehmung
  des Beschuldigten ist abzusehen, soweit sie wegen seines Zustandes nicht oder nur unter
  erheblicher Gefährdung seiner Gesundheit möglich ist; sie ist nach Wiedereintritt der
  Vernehmungsfähigkeit ehestmöglich nachzuholen. Die Untersuchungshaft darf nicht angeordnet oder
  fortgesetzt werden, wenn sie zur Bedeutung der Sache oder zu der zu erwartenden Strafe außer
  Verhältnis steht oder ihr Zweck durch Anwendung gelinderer Mittel (Abs. 5) erreicht werden kann.“
* **§ 173 Abs 2 StPO** (Einleitung und Z 1 bis 3, gekürzt): „Ein Haftgrund liegt vor, wenn auf Grund
  bestimmter Tatsachen die Gefahr besteht, der Beschuldigte werde auf freiem Fuß 1. wegen Art und
  Ausmaß der ihm voraussichtlich bevorstehenden Strafe oder aus anderen Gründen flüchten oder sich
  verborgen halten, 2. Zeugen, Sachverständige oder Mitbeschuldigte zu beeinflussen, Spuren der Tat
  zu beseitigen oder sonst die Ermittlung der Wahrheit zu erschweren versuchen, 3. ungeachtet des
  wegen einer mit mehr als sechs Monaten Freiheitsstrafe bedrohten Straftat gegen ihn geführten
  Strafverfahrens a. eine strafbare Handlung mit schweren Folgen begehen, […]“ (weiter lit b bis d:
  Wiederholung, Rückfall, Ausführung einer versuchten oder angedrohten Tat).
* **§ 173 Abs 3 Satz 1 StPO:** „Fluchtgefahr ist jedenfalls nicht anzunehmen, wenn der Beschuldigte
  einer Straftat verdächtig ist, die nicht strenger als mit fünfjähriger Freiheitsstrafe bedroht
  ist, er sich in geordneten Lebensverhältnissen befindet und einen festen Wohnsitz im Inland hat,
  es sei denn, er habe bereits Vorbereitungen zur Flucht getroffen.“
* **§ 173 Abs 4 Satz 1 StPO:** „Die Untersuchungshaft darf nicht verhängt, aufrecht erhalten oder
  fortgesetzt werden, wenn die Haftzwecke auch durch eine gleichzeitige Strafhaft oder Haft anderer
  Art erreicht werden können.“
* **§ 174 Abs 1 Satz 5 StPO:** „In jedem Fall hat das Gericht längstens binnen 48 Stunden nach der
  Einlieferung zu entscheiden, ob der Beschuldigte, allenfalls unter Anwendung gelinderer Mittel
  (§ 173 Abs. 5), freigelassen oder ob die Untersuchungshaft verhängt wird.“
* **§ 174 Abs 2 Satz 3 StPO:** „Wird die Untersuchungshaft verhängt, so ist die Zustellung an den
  Beschuldigten binnen 24 Stunden zu veranlassen […]“
* **§ 174 Abs 4 Satz 1 StPO:** „Eine Beschwerde des Beschuldigten gegen die Verhängung der
  Untersuchungshaft löst die Haftfrist nach § 175 Abs. 2 Z 2 aus.“
* **§ 175 Abs 1 und 2 StPO:** „Ein Beschluss, mit dem die Untersuchungshaft verhängt oder
  fortgesetzt wird, ist längstens für einen bestimmten Zeitraum wirksam (Haftfrist); der Ablauftag
  ist im Beschluss anzuführen. Vor Ablauf der Haftfrist ist eine Haftverhandlung durchzuführen oder
  der Beschuldigte zu enthaften. (2) Die Haftfrist beträgt 1. 14 Tage ab Verhängung der
  Untersuchungshaft, 2. einen Monat ab erstmaliger Fortsetzung der Untersuchungshaft, 3. zwei Monate
  ab weiterer Fortsetzung der Untersuchungshaft.“
* **§ 175 Abs 3 StPO:** „Ist die Durchführung der Haftverhandlung vor Ablauf der Haftfrist wegen
  eines unvorhersehbaren oder unabwendbaren Ereignisses unmöglich, so kann die Haftverhandlung auf
  einen der drei dem Fristablauf folgenden Arbeitstage verlegt werden; in diesem Fall verlängert
  sich die Haftfrist entsprechend.“
* **§ 175 Abs 5 Satz 1 StPO:** „Nach Einbringen der Anklage ist die Wirksamkeit eines Beschlusses
  auf Verhängung oder Fortsetzung der Untersuchungshaft durch die Haftfrist nicht mehr begrenzt;
  […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "StPO §173" --gericht Justiz`.
* **OGH RS0134434** (Norm StPO § 173 Abs 2 Z 3 lit b): „Nicht bloß leichte Folgen iSd § 173 Abs 2 Z 3
  lit b StPO liegen bei Vermögensdelikten nur bei einem Vermögensschaden deutlich über der
  Bagatellgrenze (vgl § 141 StGB) aus einer Tat (nicht durch Zusammenrechnung) vor“. Das Modell
  stuft die Tatbegehungsgefahr insgesamt als Parameter ein (`tatbegehungsgefahr`), dieser
  Rechtssatz fließt nicht in eine Definition ein.
* **OGH RS0131863** (Normen StPO § 170, § 173 Abs 1, Abs 5): „Eine Substitution der Festnahme
  (§ 170 StPO) durch gelindere Mittel sieht das Gesetz nicht vor.“ Das Modell kennt gelindere Mittel
  nur bei der Untersuchungshaft (`gelindereMittelGenuegen`), nicht bei der Festnahme.
* **OGH RS0061196** (Normen GRBG § 2 Abs 1, StPO § 173, § 180): Bei gegebenem dringenden
  Tatverdacht rechtfertigt bereits ein Haftgrund die Aufrechterhaltung der Untersuchungshaft; der
  Rechtssatz nennt § 180 Abs 2 Z 3 lit a StPO. Das stützt die Oder-Verknüpfung der Haftgründe in
  `haftgrund`.

## Befunde

* **Geordnete Verhältnisse schließen Fluchtgefahr aus (`geordnete_verhaeltnisse_keine_fluchtgefahr`):**
  Bei Höchstmaß bis fünf Jahre, geordneten Lebensverhältnissen und festem Wohnsitz im Inland gibt es
  keinen Haftgrund der Fluchtgefahr, auch wenn der Aufrufer eine Fluchtgefahr „sieht“, außer es gab
  Fluchtvorbereitungen. Bei 61 Monaten Höchstmaß gilt der Ausschluss nicht mehr.
* **Ohne Antrag nie (`ohne_antrag_keine_uhaft`):** Ohne Antrag der Staatsanwaltschaft ist die
  Untersuchungshaft unzulässig, auch bei dringendem Tatverdacht und Haftgrund.
* **Tatbegehungsgefahr nur ab mehr als 6 Monaten Höchstmaß (`kein_tathaftgrund_bei_geringer_drohung`).**
* **Haftfristen sind nie kürzer als die vorige (`haftfrist_waechst`):** 14 Tage, dann ein Monat, dann
  zwei Monate; ab der zweiten Fortsetzung bleibt die Frist gleich (zwei Monate). Auch der
  kürzeste Monat (28 Tage) ist länger als die erste Frist. Nach der Anklage gibt es keine
  Begrenzung mehr (`haftfrist_nach_anklage_unbegrenzt`).
* **Beschwerde und Frist (`beschwerde_loest_monatsfrist_aus`):** Die Beschwerde gegen die Verhängung
  löst die Monatsfrist des § 175 Abs 2 Z 2 aus.

**Annahmen:** (1) „Bestimmte Tatsachen“, Fluchtgefahr, Verdunkelungsgefahr, Tatbegehungsgefahr,
Verhältnismäßigkeit, Ausreichen gelinderer Mittel und dringender Tatverdacht sind Parameter des
Aufrufers; das Modell wertet sie nicht. (2) Freiheitsstrafen in Monaten (aus
`StGB.AllgemeinerTeil.Strafdrohung`); „mindestens zehnjährig“ heißt Mindestmaß ab 120 Monaten.
(3) Haftfristen sind Tage oder Monate; ein Monat wird mit mindestens 28 und höchstens 31 Tagen
gerechnet.

## Wertung Verhältnismäßigkeit (AP 177)

Die Verhältnismäßigkeit (§ 170 Abs 3 und § 173 Abs 1 Satz 3: nicht außer Verhältnis) ist in beiden Lagen (`Festnahmelage`,
`Haftlage`) seit AP 177 eine `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := true`; die Voreinstellung ist
`offen`. Die Ergebnisse haben dafür je einen eigenen Ausgang: `FestnahmeErgebnis.verhaeltnismaessigkeitOffen` und
`UhaftErgebnis.verhaeltnismaessigkeitOffen` (alle anderen Erfordernisse liegen vor, soweit sie angegeben sind: Die übrigen Erfordernisse
sind noch `Bool` mit Voreinstellung, etwa `dringenderTatverdacht := true`; nur diese Wertung fehlt). Fehlt ein anderes
Erfordernis, steht die Unzulässigkeit schon bei offener Wertung fest und bleibt bei jeder Entscheidung bestehen
(`festnahme_offen_unzulaessig_bleibt`, `uhaft_offen_unzulaessig_bleibt`). Die übrigen Wertungen (`dringenderTatverdacht`,
Fluchtgefahr usw.) bleiben `Bool` (Voreinstellung `true` bei `dringenderTatverdacht` ist ein weiterer Kandidat).

## Nicht modelliert

* Die vier Tatbegehungs-Haftgründe des § 173 Abs 2 Z 3 lit a bis d im Einzelnen, Abs 3 Satz 2 und 3.
* Gelindere Mittel im Einzelnen (§ 173 Abs 5), Hausarrest (§ 173a), Haftverhandlung (§ 174 Abs 3
  und § 176), Höchstdauer der Untersuchungshaft (§ 178), Haftbeschwerde und Grundrechtsbeschwerde.
* Zuständigkeiten (Staatsanwaltschaft, Kriminalpolizei, Gericht) und das Verfahren bei der
  Festnahme (§§ 171, 172), Fristberechnung nach Kalendertagen und Feiertagen.
* Verzicht auf die Haftverhandlung (§ 175 Abs 4) und der Inhalt des Haftbeschlusses (§ 174 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Haft

open StGB.AllgemeinerTeil Diversion

/-- Ist das Mindestmaß der Freiheitsstrafe mindestens `monate` Monate? „Lebenslang“ ja, sonst
    nein, außer bei einer befristeten Freiheitsstrafe mit hinreichend hohem Mindestmaß. -/
def mindestmassAb (d : Strafdrohung) (monate : Nat) : Bool :=
  match d with
  | .freiheitsstrafeMonate mn _ => decide (monate ≤ mn)
  | .lebenslang => true
  | _ => false

/-! ## § 170: Festnahme -/

/-- Lage bei der Festnahme (§ 170 StPO); „bestimmte Tatsachen“ und Wertungen sind Parameter. -/
structure Festnahmelage where
  /-- Strafdrohung der Tat, deren der Verdächtige verdächtig ist. -/
  drohung : Strafdrohung
  /-- § 170 Abs 1 Z 1: auf frischer Tat betreten oder unmittelbar danach (siehe Wortlaut). -/
  frischeTat : Bool := false
  /-- § 170 Abs 1 Z 2: flüchtig, verborgen, oder Gefahr auf Grund bestimmter Tatsachen. -/
  fluchtgefahr : Bool := false
  /-- § 170 Abs 1 Z 3: Beeinflussung von Zeugen, Spurenbeseitigung usw. versucht oder zu befürchten. -/
  verdunkelung : Bool := false
  /-- § 170 Abs 1 Z 4 (Wertung): Es ist anzunehmen, dass eine eben solche Tat oder die angelastete
      versuchte oder angedrohte Tat begangen wird. -/
  tatbegehung : Bool := false
  /-- § 170 Abs 2: Auf Grund bestimmter Tatsachen ist anzunehmen, dass alle Haftgründe der Z 2 bis 4
      auszuschließen sind. -/
  haftgruendeAusgeschlossen : Bool := false
  /-- § 170 Abs 3: Festnahme und Anhaltung stehen nicht außer Verhältnis (Wertung, Parameter; seit AP 177 `Wertung`, Voreinstellung
      `offen`, früher `Bool := true`). -/
  verhaeltnismaessig : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 170 StPO. -/
inductive FestnahmeErgebnis where
  /-- § 170 Abs 3: außer Verhältnis, nicht zulässig. -/
  | unverhaeltnismaessig
  /-- Kein Festnahmegrund nach Abs 1, nicht zulässig. -/
  | keinGrund
  /-- Zulässig nach Abs 1. -/
  | zulaessig
  /-- Abs 2: Die Festnahme muss angeordnet werden. -/
  | anzuordnen
  /-- Ein Festnahmegrund liegt vor (Abs 1 oder 2), aber die Wertung der Verhältnismäßigkeit (Abs 3) ist nicht entschieden (AP 177):
      Weder zulässig noch unzulässig. -/
  | verhaeltnismaessigkeitOffen
  deriving DecidableEq, Repr

/-- § 170 Abs 1 Z 1 bis 4: Liegt einer der Festnahmegründe vor? Z 4 verlangt eine mit mehr als sechs
    Monaten Freiheitsstrafe bedrohte Tat. -/
def festnahmegrund (l : Festnahmelage) : Bool :=
  l.frischeTat || l.fluchtgefahr || l.verdunkelung || (hoechstmassUeber l.drohung 6 && l.tatbegehung)

/-- § 170 Abs 1 und 2 StPO ohne den Maßstab des Abs 3: Abs 2 verlangt die Anordnung bei Verbrechen mit mindestens zehnjähriger
    Freiheitsstrafe, wenn nicht alle Haftgründe auszuschließen sind. Ergebnis `anzuordnen`, `zulaessig` oder `keinGrund`. -/
def festnahmeOhneVerhaeltnis (l : Festnahmelage) : FestnahmeErgebnis :=
  if mindestmassAb l.drohung 120 && !l.haftgruendeAusgeschlossen then .anzuordnen
  else if festnahmegrund l then .zulaessig
  else .keinGrund

/-- § 170 Abs 1 bis 3 StPO. Abs 3 geht vor (`nein`: `unverhaeltnismaessig`). Bei `ja` gilt `festnahmeOhneVerhaeltnis`. Ist die
    Verhältnismäßigkeit `offen` (nicht entschieden), liefert die Prüfung `verhaeltnismaessigkeitOffen`, wenn ein Festnahmegrund
    vorliegt oder die Anordnung geboten wäre; ohne Grund `keinGrund` (die Festnahme ist dann bei keiner Entscheidung der Wertung
    zulässig). -/
def festnahme (l : Festnahmelage) : FestnahmeErgebnis :=
  match l.verhaeltnismaessig with
  | .nein => .unverhaeltnismaessig
  | .ja => festnahmeOhneVerhaeltnis l
  | .offen =>
    if festnahmeOhneVerhaeltnis l = .keinGrund then .keinGrund else .verhaeltnismaessigkeitOffen

/-- Befund (§ 170 Abs 3): Außer Verhältnis ist die Festnahme nie zulässig oder anzuordnen. -/
theorem unverhaeltnismaessig_keine_festnahme (l : Festnahmelage) (h : l.verhaeltnismaessig = .nein) :
    festnahme l = .unverhaeltnismaessig := by
  unfold festnahme
  simp [h]

/-- **Satz (offene Wertung, Festnahme, AP 177):** Liegt bei offener Verhältnismäßigkeit kein Festnahmegrund vor (`keinGrund`), ist die
    Festnahme bei jeder Entscheidung der Wertung unzulässig: `keinGrund` bei `ja` oder `offen`, `unverhaeltnismaessig` bei `nein`. Die
    Wertung muss dann nicht entschieden werden. -/
theorem festnahme_offen_unzulaessig_bleibt (l : Festnahmelage) (w : Grundlagen.Wertung.Wertung)
    (h : l.verhaeltnismaessig = .offen) (hk : festnahme l = .keinGrund) :
    festnahme { l with verhaeltnismaessig := w } = .keinGrund ∨
      festnahme { l with verhaeltnismaessig := w } = .unverhaeltnismaessig := by
  have hk' : festnahmeOhneVerhaeltnis l = .keinGrund := by
    by_cases hc : festnahmeOhneVerhaeltnis l = .keinGrund
    · exact hc
    · simp [festnahme, h, hc] at hk
  have e : festnahmeOhneVerhaeltnis { l with verhaeltnismaessig := w } = festnahmeOhneVerhaeltnis l := rfl
  cases w <;> simp [festnahme, e, hk']

/-- Befund (§ 170 Abs 1 Z 4): Bei einem Höchstmaß bis sechs Monate trägt die Tatbegehungsgefahr allein
    keine Festnahme. -/
theorem festnahme_z4_braucht_mehr_als_6_monate (l : Festnahmelage)
    (h6 : hoechstmassUeber l.drohung 6 = false) (h1 : l.frischeTat = false)
    (h2 : l.fluchtgefahr = false) (h3 : l.verdunkelung = false) : festnahmegrund l = false := by
  unfold festnahmegrund
  simp [h6, h1, h2, h3]

/-- Nicht-Leerheit: Jeder Ausgang kommt vor. Raub (§ 142 StGB, 1 bis 10 Jahre) hat ein Mindestmaß
    unter zehn Jahren, ein Verbrechen mit zehn bis zwanzig Jahren dagegen ist anzuordnen. -/
theorem beispiele_festnahme :
    festnahme { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .nein }
      = .unverhaeltnismaessig ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 12, verhaeltnismaessig := .ja } = .keinGrund ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .ja } = .zulaessig ∧
    festnahme { drohung := .freiheitsstrafeMonate 12 120, haftgruendeAusgeschlossen := true, verhaeltnismaessig := .ja } = .keinGrund ∧
    festnahme { drohung := .freiheitsstrafeMonate 12 120, verhaeltnismaessig := .ja } = .keinGrund ∧
    festnahme { drohung := .freiheitsstrafeMonate 120 240, verhaeltnismaessig := .ja } = .anzuordnen ∧
    festnahme { drohung := .lebenslang, verhaeltnismaessig := .ja } = .anzuordnen ∧
    festnahme { drohung := .lebenslang, haftgruendeAusgeschlossen := true, verhaeltnismaessig := .ja } = .keinGrund ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 7, tatbegehung := true, verhaeltnismaessig := .ja } = .zulaessig ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 6, tatbegehung := true, verhaeltnismaessig := .ja } = .keinGrund := by
  decide

/-- **Beispiel (offene Wertung, Festnahme, AP 177):** Auf frischer Tat betreten, die Verhältnismäßigkeit nicht entschieden: Das Ergebnis
    ist `verhaeltnismaessigkeitOffen` (mit `ja` zulässig, mit `nein` unverhältnismäßig). Fehlt der Festnahmegrund, steht die
    Unzulässigkeit schon fest: `keinGrund`, und bei jeder Entscheidung `keinGrund` oder `unverhaeltnismaessig`
    (`festnahme_offen_unzulaessig_bleibt`). -/
theorem festnahme_offen_beispiele :
    festnahme { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true } = .verhaeltnismaessigkeitOffen ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .ja } = .zulaessig ∧
    festnahme { drohung := .freiheitsstrafeMonate 120 240 } = .verhaeltnismaessigkeitOffen ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 12 } = .keinGrund ∧
    festnahme { drohung := .freiheitsstrafeMonate 0 12, verhaeltnismaessig := .nein } = .unverhaeltnismaessig := by
  decide

/-- Der Satz `festnahme_offen_unzulaessig_bleibt` angewendet (Nicht-Leerheit der Annahmen). -/
example : festnahme { drohung := .freiheitsstrafeMonate 0 12, verhaeltnismaessig := .ja } = .keinGrund ∨
    festnahme { drohung := .freiheitsstrafeMonate 0 12, verhaeltnismaessig := .ja } = .unverhaeltnismaessig :=
  festnahme_offen_unzulaessig_bleibt { drohung := .freiheitsstrafeMonate 0 12 } .ja rfl (by decide)

/-! ## § 173: Untersuchungshaft -/

/-- Lage bei der Entscheidung über die Untersuchungshaft (§ 173 StPO). -/
structure Haftlage where
  /-- Strafdrohung der angelasteten Tat. -/
  drohung : Strafdrohung
  /-- § 173 Abs 1: Antrag der Staatsanwaltschaft. Achtung, Default `true` (Antrag liegt vor): Wer
      einen Fall ohne Antrag prüft, muss `antrag := false` ausdrücklich setzen (siehe
      `Faelle.RaufereiDiversion`). Dasselbe gilt für die Defaults von `dringenderTatverdacht` und
      `vernommen`. -/
  antrag : Bool := true
  /-- § 173 Abs 1: dringender Tatverdacht (Wertung, Parameter). -/
  dringenderTatverdacht : Bool := true
  /-- § 173 Abs 1: vom Gericht zur Sache und zu den Voraussetzungen vernommen. -/
  vernommen : Bool := true
  /-- § 173 Abs 1 Satz 2: Vernehmung wegen des Zustands nicht oder nur mit erheblicher Gefährdung der
      Gesundheit möglich (dann ist abzusehen und nachzuholen). -/
  vernehmungUnmoeglich : Bool := false
  /-- § 173 Abs 2 Z 1 (Wertung): Gefahr der Flucht oder des Verborgenhaltens auf Grund bestimmter
      Tatsachen. -/
  fluchtgefahr : Bool := false
  /-- § 173 Abs 2 Z 2 (Wertung): Gefahr der Verdunkelung. -/
  verdunkelungsgefahr : Bool := false
  /-- § 173 Abs 2 Z 3 (Wertung): Tatbegehungsgefahr in einer der Formen lit a bis d. -/
  tatbegehungsgefahr : Bool := false
  /-- § 173 Abs 3 Satz 1: geordnete Lebensverhältnisse. -/
  geordneteVerhaeltnisse : Bool := false
  /-- § 173 Abs 3 Satz 1: fester Wohnsitz im Inland. -/
  festerWohnsitzInland : Bool := false
  /-- § 173 Abs 3 Satz 1: bereits Vorbereitungen zur Flucht getroffen. -/
  fluchtvorbereitungen : Bool := false
  /-- § 173 Abs 1 Satz 3: nicht außer Verhältnis zur Bedeutung der Sache oder zur zu erwartenden
      Strafe (Wertung, Parameter; seit AP 177 `Wertung`, Voreinstellung `offen`, früher `Bool := true`). -/
  verhaeltnismaessig : Grundlagen.Wertung.Wertung := .offen
  /-- § 173 Abs 1 Satz 3 und Abs 5: Der Zweck ist durch gelindere Mittel erreichbar (Wertung). -/
  gelindereMittelGenuegen : Bool := false
  /-- § 173 Abs 4: Haftzwecke sind auch durch Strafhaft oder Haft anderer Art erreichbar. -/
  andereHaftGenuegt : Bool := false
  deriving DecidableEq, Repr

/-- § 173 Abs 3 Satz 1: Ist Fluchtgefahr trotz der Einschätzung `l.fluchtgefahr` anzunehmen? Nicht,
    wenn die Tat nicht strenger als mit fünf Jahren Freiheitsstrafe bedroht ist, geordnete
    Lebensverhältnisse und fester Wohnsitz im Inland bestehen und keine Fluchtvorbereitungen
    getroffen wurden. -/
def fluchtgefahrAnnehmbar (l : Haftlage) : Bool :=
  l.fluchtgefahr &&
    !(!hoechstmassUeber l.drohung 60 && l.geordneteVerhaeltnisse && l.festerWohnsitzInland &&
      !l.fluchtvorbereitungen)

/-- § 173 Abs 2 Z 3 Einleitung: Tatbegehungsgefahr setzt eine mit mehr als sechs Monaten
    Freiheitsstrafe bedrohte Straftat voraus. -/
def tatbegehungAnnehmbar (l : Haftlage) : Bool :=
  l.tatbegehungsgefahr && hoechstmassUeber l.drohung 6

/-- § 173 Abs 2: Liegt ein Haftgrund vor? Es genügt einer (§ 173 Abs 1: „einer der im Abs. 2
    angeführten Haftgründe“). -/
def haftgrund (l : Haftlage) : Bool :=
  fluchtgefahrAnnehmbar l || l.verdunkelungsgefahr || tatbegehungAnnehmbar l

/-- Was einer Untersuchungshaft im Weg steht (§ 173 Abs 1, 4). -/
inductive Hindernis where
  | keinAntrag
  | keinDringenderTatverdacht
  | nichtVernommen
  | keinHaftgrund
  | unverhaeltnismaessig
  | gelindereMittel
  | andereHaft
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 173 StPO. -/
inductive UhaftErgebnis where
  | zulaessig
  | unzulaessig (grund : Hindernis)
  /-- Alle Erfordernisse liegen vor und kein gelinderes Mittel oder keine andere Haft steht entgegen, aber die Wertung der
      Verhältnismäßigkeit ist nicht entschieden (AP 177): weder zulässig noch unzulässig. -/
  | verhaeltnismaessigkeitOffen
  deriving DecidableEq, Repr

/-- § 173 Abs 1 und 4 StPO: Verhängung und Fortsetzung sind nur zulässig, wenn alle Voraussetzungen
    zugleich vorliegen; gemeldet wird das erste fehlende Erfordernis in der Reihenfolge des Gesetzes. Die Verhältnismäßigkeit ist
    seit AP 177 eine `Wertung`: `nein` meldet `unverhaeltnismaessig` an der Stelle des Gesetzes; bei `offen` entscheiden zuerst
    die übrigen Erfordernisse (gelindere Mittel, andere Haft), und nur wenn sonst alles vorliegt, ist das Ergebnis
    `verhaeltnismaessigkeitOffen`. -/
def pruefeUhaft (l : Haftlage) : UhaftErgebnis :=
  if !l.antrag then .unzulaessig .keinAntrag
  else if !l.dringenderTatverdacht then .unzulaessig .keinDringenderTatverdacht
  else if !(l.vernommen || l.vernehmungUnmoeglich) then .unzulaessig .nichtVernommen
  else if !haftgrund l then .unzulaessig .keinHaftgrund
  else if l.verhaeltnismaessig = .nein then .unzulaessig .unverhaeltnismaessig
  else if l.gelindereMittelGenuegen then .unzulaessig .gelindereMittel
  else if l.andereHaftGenuegt then .unzulaessig .andereHaft
  else if l.verhaeltnismaessig = .offen then .verhaeltnismaessigkeitOffen
  else .zulaessig

/-- Befund (§ 173 Abs 1): Ohne Antrag der Staatsanwaltschaft ist die Untersuchungshaft nie zulässig. -/
theorem ohne_antrag_keine_uhaft (l : Haftlage) (h : l.antrag = false) :
    pruefeUhaft l = .unzulaessig .keinAntrag := by
  unfold pruefeUhaft
  simp [h]

/-- Befund (§ 173 Abs 1, 4): Zulässig ist die Untersuchungshaft genau dann, wenn alle Erfordernisse
    zugleich vorliegen. -/
theorem uhaft_zulaessig_iff (l : Haftlage) :
    pruefeUhaft l = .zulaessig ↔
      (l.antrag = true ∧ l.dringenderTatverdacht = true ∧
        (l.vernommen = true ∨ l.vernehmungUnmoeglich = true) ∧ haftgrund l = true ∧
        l.verhaeltnismaessig = .ja ∧ l.gelindereMittelGenuegen = false ∧
        l.andereHaftGenuegt = false) := by
  unfold pruefeUhaft
  cases l.antrag <;> cases l.dringenderTatverdacht <;> cases l.vernommen <;>
    cases l.vernehmungUnmoeglich <;> cases haftgrund l <;> cases l.verhaeltnismaessig <;>
    cases l.gelindereMittelGenuegen <;> cases l.andereHaftGenuegt <;> simp

/-- Die Erfordernisse der Untersuchungshaft ohne die Verhältnismäßigkeit (Antrag, dringender Tatverdacht, Vernehmung, Haftgrund, kein
    gelinderes Mittel, keine andere Haft genügt). -/
def uhaftErfordernisseOhneVerhaeltnis (l : Haftlage) : Prop :=
  l.antrag = true ∧ l.dringenderTatverdacht = true ∧ (l.vernommen = true ∨ l.vernehmungUnmoeglich = true) ∧
    haftgrund l = true ∧ l.gelindereMittelGenuegen = false ∧ l.andereHaftGenuegt = false

/-- **Satz (Verhältnismäßigkeit entscheidet erst zuletzt, AP 177):** Die Untersuchungshaft ist genau dann zulässig, wenn die übrigen
    Erfordernisse vorliegen und die Verhältnismäßigkeit `ja` ist; das Ergebnis ist genau dann `verhaeltnismaessigkeitOffen`, wenn
    die übrigen Erfordernisse vorliegen und die Wertung `offen` ist. -/
theorem uhaft_zulaessig_oder_offen_iff (l : Haftlage) :
    (pruefeUhaft l = .zulaessig ↔ uhaftErfordernisseOhneVerhaeltnis l ∧ l.verhaeltnismaessig = .ja) ∧
    (pruefeUhaft l = .verhaeltnismaessigkeitOffen ↔
      uhaftErfordernisseOhneVerhaeltnis l ∧ l.verhaeltnismaessig = .offen) := by
  unfold pruefeUhaft uhaftErfordernisseOhneVerhaeltnis
  cases l.antrag <;> cases l.dringenderTatverdacht <;> cases l.vernommen <;>
    cases l.vernehmungUnmoeglich <;> cases haftgrund l <;> cases l.verhaeltnismaessig <;>
    cases l.gelindereMittelGenuegen <;> cases l.andereHaftGenuegt <;> simp

/-- **Satz (offene Wertung, Untersuchungshaft, AP 177):** Ist die Untersuchungshaft bei offener Verhältnismäßigkeit schon unzulässig
    (`unzulaessig` mit irgendeinem Hindernis), so ist sie bei jeder Entscheidung der Wertung weder zulässig noch bloß „offen“. Die
    Wertung muss dann nicht entschieden werden. -/
theorem uhaft_offen_unzulaessig_bleibt (l : Haftlage) (w : Grundlagen.Wertung.Wertung) (g : Hindernis)
    (h : l.verhaeltnismaessig = .offen) (hg : pruefeUhaft l = .unzulaessig g) :
    pruefeUhaft { l with verhaeltnismaessig := w } ≠ .zulaessig ∧
    pruefeUhaft { l with verhaeltnismaessig := w } ≠ .verhaeltnismaessigkeitOffen := by
  have hC : ¬ uhaftErfordernisseOhneVerhaeltnis l := by
    intro hc
    have := ((uhaft_zulaessig_oder_offen_iff l).2).mpr ⟨hc, h⟩
    rw [hg] at this
    exact UhaftErgebnis.noConfusion this
  have e : uhaftErfordernisseOhneVerhaeltnis { l with verhaeltnismaessig := w } ↔
      uhaftErfordernisseOhneVerhaeltnis l := Iff.rfl
  constructor
  · intro h1
    exact hC (e.1 ((uhaft_zulaessig_oder_offen_iff _).1.mp h1).1)
  · intro h1
    exact hC (e.1 ((uhaft_zulaessig_oder_offen_iff _).2.mp h1).1)

/-- Befund (§ 173 Abs 3 Satz 1): Bei Höchstmaß bis fünf Jahre, geordneten Lebensverhältnissen, festem
    Wohnsitz im Inland und ohne Fluchtvorbereitungen ist Fluchtgefahr nicht anzunehmen. -/
theorem geordnete_verhaeltnisse_keine_fluchtgefahr (l : Haftlage)
    (h5 : hoechstmassUeber l.drohung 60 = false) (hg : l.geordneteVerhaeltnisse = true)
    (hw : l.festerWohnsitzInland = true) (hv : l.fluchtvorbereitungen = false) :
    fluchtgefahrAnnehmbar l = false := by
  unfold fluchtgefahrAnnehmbar
  simp [h5, hg, hw, hv]

/-- Befund (§ 173 Abs 2 Z 3): Bei einem Höchstmaß bis sechs Monate gibt es keinen Haftgrund der
    Tatbegehungsgefahr. -/
theorem kein_tathaftgrund_bei_geringer_drohung (l : Haftlage)
    (h : hoechstmassUeber l.drohung 6 = false) : tatbegehungAnnehmbar l = false := by
  unfold tatbegehungAnnehmbar
  simp [h]

/-- Nicht-Leerheit: Die Untersuchungshaft wird in einem Beispiel verhängt (eine Tat mit ein bis zehn
    Jahren Freiheitsstrafe, etwa Raub nach § 142 StGB, ohne Bindung im Inland, Höchstmaß über fünf
    Jahre), und jedes Hindernis kommt einmal vor. -/
theorem beispiele_uhaft :
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, verhaeltnismaessig := .ja } = .zulaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := false, verhaeltnismaessig := .ja }
      = .unzulaessig .keinAntrag ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true,
                  dringenderTatverdacht := false, verhaeltnismaessig := .ja } = .unzulaessig .keinDringenderTatverdacht ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, vernommen := false, verhaeltnismaessig := .ja }
      = .unzulaessig .nichtVernommen ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, vernommen := false,
                  vernehmungUnmoeglich := true, verhaeltnismaessig := .ja } = .zulaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, verhaeltnismaessig := .ja } = .unzulaessig .keinHaftgrund ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true,
                  verhaeltnismaessig := .nein } = .unzulaessig .unverhaeltnismaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true,
                  gelindereMittelGenuegen := true, verhaeltnismaessig := .ja } = .unzulaessig .gelindereMittel ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true,
                  andereHaftGenuegt := true, verhaeltnismaessig := .ja } = .unzulaessig .andereHaft := by
  decide

/-- **Beispiel (offene Wertung, Untersuchungshaft, AP 177):** Mit allen Erfordernissen, aber ohne Entscheidung zur Verhältnismäßigkeit,
    ist das Ergebnis `verhaeltnismaessigkeitOffen`; mit `ja` zulässig, mit `nein` unzulässig. Was auch bei offener Wertung feststeht:
    Fehlt der Antrag (oder steht ein gelinderes Mittel oder andere Haft entgegen), ist die Untersuchungshaft unzulässig, gleich wie die
    Verhältnismäßigkeit ausfällt (`uhaft_offen_unzulaessig_bleibt`). -/
theorem uhaft_offen_beispiele :
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true } = .verhaeltnismaessigkeitOffen ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, verhaeltnismaessig := .ja } = .zulaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, verhaeltnismaessig := .nein }
      = .unzulaessig .unverhaeltnismaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := false } = .unzulaessig .keinAntrag ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, gelindereMittelGenuegen := true }
      = .unzulaessig .gelindereMittel ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, gelindereMittelGenuegen := true,
                  verhaeltnismaessig := .nein } = .unzulaessig .unverhaeltnismaessig := by
  decide

/-- Der Satz `uhaft_offen_unzulaessig_bleibt` angewendet (Nicht-Leerheit der Annahmen: Wertung offen, Untersuchungshaft schon
    unzulässig): Auch mit `ja` ist sie nicht zulässig. -/
example :
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := false, verhaeltnismaessig := .ja }
      ≠ .zulaessig :=
  (uhaft_offen_unzulaessig_bleibt { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := false } .ja
    .keinAntrag rfl (by decide)).1

/-- Nicht-Leerheit zu Abs 3 Satz 1: Bei 60 Monaten Höchstmaß mit geordneten Verhältnissen und festem
    Wohnsitz keine Fluchtgefahr, bei 61 Monaten schon, und mit Fluchtvorbereitungen wieder. -/
theorem beispiele_fluchtgefahr :
    fluchtgefahrAnnehmbar { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true,
                            geordneteVerhaeltnisse := true, festerWohnsitzInland := true } = false ∧
    fluchtgefahrAnnehmbar { drohung := .freiheitsstrafeMonate 0 61, fluchtgefahr := true,
                            geordneteVerhaeltnisse := true, festerWohnsitzInland := true } = true ∧
    fluchtgefahrAnnehmbar { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true,
                            geordneteVerhaeltnisse := true, festerWohnsitzInland := true,
                            fluchtvorbereitungen := true } = true ∧
    fluchtgefahrAnnehmbar { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true,
                            geordneteVerhaeltnisse := true } = true := by
  decide

/-! ## §§ 174, 175: Entscheidungsfristen und Haftfristen -/

/-- § 174 Abs 1 Satz 5: Das Gericht entscheidet längstens binnen 48 Stunden nach der Einlieferung. -/
def entscheidungsfristStunden : Nat := 48

/-- § 174 Abs 2 Satz 3: Die Zustellung des Haftbeschlusses ist binnen 24 Stunden zu veranlassen. -/
def zustellungsfristStunden : Nat := 24

/-- § 174 Abs 1: Wurde `stunden` Stunden nach der Einlieferung entschieden, ist das rechtzeitig? -/
def entscheidungRechtzeitig (stunden : Nat) : Bool := decide (stunden ≤ entscheidungsfristStunden)

/-- Dauer einer Haftfrist. -/
inductive Dauer where
  | tage (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Kürzeste Länge in Tagen (ein Monat mindestens 28 Tage). -/
def Dauer.mindestTage : Dauer → Nat
  | .tage n => n
  | .monate n => 28 * n

/-- Längste Länge in Tagen (ein Monat höchstens 31 Tage). -/
def Dauer.hoechstTage : Dauer → Nat
  | .tage n => n
  | .monate n => 31 * n

/-- § 175 Abs 2 StPO: Haftfrist nach der Zahl der bisherigen Fortsetzungen: 14 Tage ab Verhängung, einen
    Monat ab erstmaliger Fortsetzung, zwei Monate ab weiterer Fortsetzung. -/
def haftfrist : Nat → Dauer
  | 0 => .tage 14
  | 1 => .monate 1
  | _ + 2 => .monate 2

/-- Wirksamkeit eines Haftbeschlusses. -/
inductive Wirksamkeit where
  /-- § 175 Abs 1, 2: längstens für die Haftfrist wirksam. -/
  | begrenzt (d : Dauer)
  /-- § 175 Abs 5: nach Einbringen der Anklage nicht mehr durch die Haftfrist begrenzt. -/
  | unbegrenztNachAnklage
  deriving DecidableEq, Repr

/-- § 175 Abs 1, 2 und 5 StPO. -/
def wirksamkeit (angeklagt : Bool) (fortsetzungen : Nat) : Wirksamkeit :=
  if angeklagt then .unbegrenztNachAnklage else .begrenzt (haftfrist fortsetzungen)

/-- § 175 Abs 3 StPO: Kann die Haftverhandlung wegen eines unvorhersehbaren oder unabwendbaren
    Ereignisses auf den `n`-ten Arbeitstag nach Fristablauf verlegt werden? -/
def verlegbar (ereignis : Bool) (arbeitstageNachAblauf : Nat) : Bool :=
  ereignis && decide (1 ≤ arbeitstageNachAblauf) && decide (arbeitstageNachAblauf ≤ 3)

/-- § 174 Abs 4 Satz 1: Die Beschwerde gegen die Verhängung löst die Haftfrist nach § 175 Abs 2 Z 2
    aus. -/
def fristNachBeschwerde : Dauer := haftfrist 1

/-- Befund (§ 175 Abs 2): Jede weitere Haftfrist ist nie kürzer als die vorige (auch bei kürzestem
    Monat). -/
theorem haftfrist_waechst (n : Nat) :
    (haftfrist n).mindestTage ≤ (haftfrist (n + 1)).mindestTage := by
  rcases n with _ | _ | n <;> simp [haftfrist, Dauer.mindestTage]

/-- Befund (§ 175 Abs 2 Z 1 und 2): Selbst der kürzeste Monat ist länger als 14 Tage. -/
theorem erste_frist_kuerzer_als_monat : (haftfrist 0).hoechstTage < (haftfrist 1).mindestTage := by
  decide

/-- Befund (§ 175 Abs 5): Nach der Anklage ist die Wirksamkeit durch die Haftfrist nie begrenzt, gleich
    wie viele Fortsetzungen es gab. Die Höchstdauer der Untersuchungshaft (§ 178) und Haftverhandlungen
    auf Antrag gelten weiter; sie sind nicht modelliert. -/
theorem haftfrist_nach_anklage_unbegrenzt (n : Nat) :
    wirksamkeit true n = .unbegrenztNachAnklage := by
  simp [wirksamkeit]

/-- Befund (§ 174 Abs 4): Die Beschwerde löst die Monatsfrist aus. -/
theorem beschwerde_loest_monatsfrist_aus : fristNachBeschwerde = .monate 1 := by
  rfl

/-- Nicht-Leerheit: Alle Fristen und Grenzen in Beispielen. -/
theorem beispiele_fristen :
    haftfrist 0 = .tage 14 ∧ haftfrist 1 = .monate 1 ∧ haftfrist 2 = .monate 2 ∧
    haftfrist 7 = .monate 2 ∧
    wirksamkeit false 0 = .begrenzt (.tage 14) ∧ wirksamkeit true 0 = .unbegrenztNachAnklage ∧
    entscheidungRechtzeitig 48 = true ∧ entscheidungRechtzeitig 49 = false ∧
    verlegbar true 3 = true ∧ verlegbar true 4 = false ∧ verlegbar true 0 = false ∧
    verlegbar false 1 = false := by
  decide

end AustrianLawLean.StPO.Haft
