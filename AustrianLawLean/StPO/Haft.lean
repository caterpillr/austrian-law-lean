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

## Wertungen und offene Voraussetzungen (AP 177)

Die Verhältnismäßigkeit (§ 170 Abs 3 und § 173 Abs 1 Satz 3: nicht außer Verhältnis) in `Festnahmelage` und `Haftlage` sowie der
dringende Tatverdacht (`dringenderTatverdacht`, § 173 Abs 1) sind Wertungen vom Typ `Grundlagen.Wertung.Wertung` (`ja`, `nein`,
`offen`), früher `Bool := true`; die Voreinstellung ist jeweils `offen`. Auch die beiden Verfahrensvoraussetzungen des § 173 Abs 1
(`antrag`: Antrag der Staatsanwaltschaft; `vernommen`: gerichtliche Vernehmung) sind als `Grundlagen.Wertung.Wertung` mit
Voreinstellung `offen` (früher `Bool := true`) geführt, damit eine fehlende Angabe sie nicht still als erfüllt annimmt (ist
`vernehmungUnmoeglich = true`, genügt dies nach § 173 Abs 1 Satz 2 auch bei offenem oder verneintem `vernommen`, siehe
`vernehmungW`).

Die Ergebnisse haben eigene Offen-Ausgänge: `FestnahmeErgebnis.verhaeltnismaessigkeitOffen` für die Festnahme sowie
`UhaftErgebnis.voraussetzungenOffen` (kein festgestelltes Hindernis, aber mindestens eines von `antrag`, `dringenderTatverdacht`
oder `vernehmungW` ist `offen`) und `UhaftErgebnis.verhaeltnismaessigkeitOffen` (`antrag`, `dringenderTatverdacht` und
`vernehmungW` sind entschieden `ja`, Haftgrund und die `Bool`-Parameter für gelindere Mittel und andere Haft stehen nicht entgegen,
nur `verhaeltnismaessig` ist `offen`). Alle sicher festgestellten Hindernisse werden in der Reihenfolge des Gesetzes **vor** den
Offen-Ausgängen gemeldet: Ist die Haft schon bei offenen Wertungen unzulässig, bleibt sie bei jeder Verfeinerung (`Haftlage.Verfeinert`)
unzulässig (`uhaft_unzulaessig_bleibt`, `uhaft_offen_unzulaessig_bleibt`, `festnahme_offen_unzulaessig_bleibt`); steht Zulässigkeit
bei unmöglicher Vernehmung fest, bleibt sie bei jeder Entscheidung von `vernommen` zulässig (`uhaft_zulaessig_bleibt`). Die übrigen
Parameter mit Voreinstellung `false` (Haftgründe, `gelindereMittelGenuegen`, `andereHaftGenuegt`) bleiben vorerst `Bool`.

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

/-- Lage bei der Entscheidung über die Untersuchungshaft (§ 173 StPO). Die Wertungen `dringenderTatverdacht`
    und `verhaeltnismaessig` sowie die Verfahrensvoraussetzungen `antrag` und `vernommen` sind vom Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen` (früher `Bool := true`), damit fehlende Angaben
    keine Voraussetzung still als erfüllt annehmen. -/
structure Haftlage where
  /-- Strafdrohung der angelasteten Tat. -/
  drohung : Strafdrohung
  /-- § 173 Abs 1: Antrag der Staatsanwaltschaft (Verfahrensvoraussetzung; Voreinstellung `offen`, nicht
      entschieden; früher `Bool := true`). -/
  antrag : Grundlagen.Wertung.Wertung := .offen
  /-- § 173 Abs 1: dringender Tatverdacht (Wertung, Parameter; Voreinstellung `offen`, nicht entschieden;
      früher `Bool := true`). -/
  dringenderTatverdacht : Grundlagen.Wertung.Wertung := .offen
  /-- § 173 Abs 1: vom Gericht zur Sache und zu den Voraussetzungen vernommen (Verfahrensvoraussetzung;
      Voreinstellung `offen`, nicht entschieden; früher `Bool := true`). -/
  vernommen : Grundlagen.Wertung.Wertung := .offen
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

/-- Verfeinerung einer `Haftlage`: alle `Bool`- und Datenfelder stimmen überein, und die vier
    `Grundlagen.Wertung.Wertung`-Felder (`antrag`, `dringenderTatverdacht`, `vernommen`, `verhaeltnismaessig`)
    werden im Sinn von `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert. -/
def Haftlage.Verfeinert (l l' : Haftlage) : Prop :=
  l.drohung = l'.drohung ∧
  l.vernehmungUnmoeglich = l'.vernehmungUnmoeglich ∧
  l.fluchtgefahr = l'.fluchtgefahr ∧
  l.verdunkelungsgefahr = l'.verdunkelungsgefahr ∧
  l.tatbegehungsgefahr = l'.tatbegehungsgefahr ∧
  l.geordneteVerhaeltnisse = l'.geordneteVerhaeltnisse ∧
  l.festerWohnsitzInland = l'.festerWohnsitzInland ∧
  l.fluchtvorbereitungen = l'.fluchtvorbereitungen ∧
  l.gelindereMittelGenuegen = l'.gelindereMittelGenuegen ∧
  l.andereHaftGenuegt = l'.andereHaftGenuegt ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.antrag l'.antrag ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.dringenderTatverdacht l'.dringenderTatverdacht ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.vernommen l'.vernommen ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.verhaeltnismaessig l'.verhaeltnismaessig

/-- § 173 Abs 1 Satz 1 und 2: Vernehmungsvoraussetzung als `Wertung` (Kleene-„oder“ aus `vernommen` und
    `vernehmungUnmoeglich`). Ist die Vernehmung wegen des Zustands nicht oder nur unter erheblicher
    Gesundheitsgefährdung möglich (`vernehmungUnmoeglich = true`), steht die Voraussetzung als `ja` fest,
    auch wenn `vernommen` `offen` oder `nein` ist. -/
def vernehmungW (l : Haftlage) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder l.vernommen (Grundlagen.Wertung.Wertung.ofBool l.vernehmungUnmoeglich)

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
  /-- Antrag, dringender Tatverdacht, Vernehmung und Verhältnismäßigkeit sind entschieden erfüllt, und nach
      den übergebenen `Bool`-Parametern liegt ein Haftgrund vor, ohne dass gelindere Mittel oder andere
      Haft genügen. Die `Bool`-Parameter (`haftgrund`, `gelindereMittelGenuegen`, `andereHaftGenuegt`;
      Voreinstellung `false`) haben keinen Offen-Zustand: „zulässig“ gilt unter ihrer Annahme. -/
  | zulaessig
  | unzulaessig (grund : Hindernis)
  /-- Kein festgestelltes Hindernis steht entgegen, aber mindestens eine der Voraussetzungen des § 173 Abs 1
      (`antrag`, `dringenderTatverdacht` oder `vernommen` bei möglicher Vernehmung) ist nicht entschieden
      (`offen`): weder zulässig noch unzulässig (AP 177). -/
  | voraussetzungenOffen
  /-- Antrag (`antrag = ja`), dringender Tatverdacht (`dringenderTatverdacht = ja`) und Vernehmung
      (`vernommen = ja` oder `vernehmungUnmoeglich = true`) sind entschieden erfüllt, nach den übergebenen
      `Bool`-Parametern liegt ein Haftgrund vor (`haftgrund = true`) und weder gelindere Mittel noch andere
      Haft genügen (`gelindereMittelGenuegen = false`, `andereHaftGenuegt = false`), aber die Wertung der
      Verhältnismäßigkeit (§ 173 Abs 1 Satz 3) ist nicht entschieden (`offen`): weder zulässig noch
      unzulässig (AP 177). Die übrigen als `Bool` geführten Parameter (Haftgründe, gelindere Mittel, andere
      Haft) bleiben dabei Eingaben ohne Offen-Zustand. -/
  | verhaeltnismaessigkeitOffen
  deriving DecidableEq, Repr

/-- § 173 Abs 1 und 4 StPO: Verhängung und Fortsetzung sind nur zulässig, wenn alle Voraussetzungen
    zugleich vorliegen; gemeldet wird das erste sicher fehlende Erfordernis in der Reihenfolge des Gesetzes.
    Erst wenn kein Hindernis feststeht, greifen die Offen-Ausgänge: `voraussetzungenOffen`, wenn `antrag`,
    `dringenderTatverdacht` oder `vernehmungW` `offen` ist; `verhaeltnismaessigkeitOffen`, wenn diese
    entschieden erfüllt sind und nur `verhaeltnismaessig` `offen` ist. Annahme für `zulaessig`: Haftgrund
    sowie `gelindereMittelGenuegen` und `andereHaftGenuegt` kommen als `Bool` ohne Offen-Zustand herein.
    `antrag` und `vernommen` sind Tatsachen (offen heißt hier „unbekannt“), keine Wertungen. -/
def pruefeUhaft (l : Haftlage) : UhaftErgebnis :=
  if l.antrag = .nein then .unzulaessig .keinAntrag
  else if l.dringenderTatverdacht = .nein then .unzulaessig .keinDringenderTatverdacht
  else if vernehmungW l = .nein then .unzulaessig .nichtVernommen
  else if !haftgrund l then .unzulaessig .keinHaftgrund
  else if l.verhaeltnismaessig = .nein then .unzulaessig .unverhaeltnismaessig
  else if l.gelindereMittelGenuegen then .unzulaessig .gelindereMittel
  else if l.andereHaftGenuegt then .unzulaessig .andereHaft
  else if l.antrag = .offen || l.dringenderTatverdacht = .offen || vernehmungW l = .offen then
    .voraussetzungenOffen
  else if l.verhaeltnismaessig = .offen then .verhaeltnismaessigkeitOffen
  else .zulaessig

/-- Befund (§ 173 Abs 1): Ohne Antrag der Staatsanwaltschaft (`antrag = nein`) ist die Untersuchungshaft nie
    zulässig. -/
theorem ohne_antrag_keine_uhaft (l : Haftlage) (h : l.antrag = .nein) :
    pruefeUhaft l = .unzulaessig .keinAntrag := by
  unfold pruefeUhaft
  simp [h]

private theorem vernehmungW_eq_ja (l : Haftlage) :
    vernehmungW l = .ja ↔ l.vernommen = .ja ∨ l.vernehmungUnmoeglich = true := by
  unfold vernehmungW
  cases l.vernommen <;> cases l.vernehmungUnmoeglich <;>
    simp [Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]

/-- Befund (§ 173 Abs 1, 4): Zulässig ist die Untersuchungshaft genau dann, wenn alle Wertungs- und
    Verfahrenserfordernisse (`antrag`, `dringenderTatverdacht`, `vernommen` oder `vernehmungUnmoeglich`,
    `verhaeltnismaessig`) entschieden vorliegen und die übrigen `Bool`-Parameter des Datensatzes
    (`haftgrund = true`, `gelindereMittelGenuegen = false`, `andereHaftGenuegt = false`; Voreinstellung
    jeweils `false`, sofern nicht gesetzt) erfüllt sind. -/
theorem uhaft_zulaessig_iff (l : Haftlage) :
    pruefeUhaft l = .zulaessig ↔
      (l.antrag = .ja ∧ l.dringenderTatverdacht = .ja ∧
        (l.vernommen = .ja ∨ l.vernehmungUnmoeglich = true) ∧ haftgrund l = true ∧
        l.verhaeltnismaessig = .ja ∧ l.gelindereMittelGenuegen = false ∧
        l.andereHaftGenuegt = false) := by
  rw [← vernehmungW_eq_ja]
  unfold pruefeUhaft
  cases l.antrag <;> cases l.dringenderTatverdacht <;> cases vernehmungW l <;>
    cases haftgrund l <;> cases l.verhaeltnismaessig <;>
    cases l.gelindereMittelGenuegen <;> cases l.andereHaftGenuegt <;> decide

/-- Die entschiedenen Erfordernisse der Untersuchungshaft ohne die Verhältnismäßigkeit (Antrag, dringender
    Tatverdacht, Vernehmung oder deren Unmöglichkeit, Haftgrund, kein gelinderes Mittel, keine andere Haft
    genügt). -/
def uhaftErfordernisseOhneVerhaeltnis (l : Haftlage) : Prop :=
  l.antrag = .ja ∧ l.dringenderTatverdacht = .ja ∧ (l.vernommen = .ja ∨ l.vernehmungUnmoeglich = true) ∧
    haftgrund l = true ∧ l.gelindereMittelGenuegen = false ∧ l.andereHaftGenuegt = false

/-- Kein festgestelltes Hindernis steht der Untersuchungshaft entgegen (keines der vier `Wertung`-Felder
    ist `nein`, ein Haftgrund liegt vor, und weder gelindere Mittel noch andere Haft genügen). -/
def uhaftKeinHindernis (l : Haftlage) : Prop :=
  l.antrag ≠ .nein ∧ l.dringenderTatverdacht ≠ .nein ∧ vernehmungW l ≠ .nein ∧
    haftgrund l = true ∧ l.verhaeltnismaessig ≠ .nein ∧ l.gelindereMittelGenuegen = false ∧
    l.andereHaftGenuegt = false

/-- **Satz (Zulässigkeit und Offen-Ausgänge, AP 177):** Die Untersuchungshaft ist genau dann zulässig, wenn
    `uhaftErfordernisseOhneVerhaeltnis` gilt und `verhaeltnismaessig = ja`; das Ergebnis ist genau dann
    `verhaeltnismaessigkeitOffen`, wenn `uhaftErfordernisseOhneVerhaeltnis` gilt und `verhaeltnismaessig = offen`;
    und es ist genau dann `voraussetzungenOffen`, wenn kein Hindernis feststeht (`uhaftKeinHindernis`), aber
    mindestens eine der Voraussetzungen `antrag`, `dringenderTatverdacht` oder `vernehmungW` `offen` ist. -/
theorem uhaft_zulaessig_oder_offen_iff (l : Haftlage) :
    (pruefeUhaft l = .zulaessig ↔ uhaftErfordernisseOhneVerhaeltnis l ∧ l.verhaeltnismaessig = .ja) ∧
    (pruefeUhaft l = .verhaeltnismaessigkeitOffen ↔
      uhaftErfordernisseOhneVerhaeltnis l ∧ l.verhaeltnismaessig = .offen) ∧
    (pruefeUhaft l = .voraussetzungenOffen ↔
      uhaftKeinHindernis l ∧
        (l.antrag = .offen ∨ l.dringenderTatverdacht = .offen ∨ vernehmungW l = .offen)) := by
  unfold pruefeUhaft uhaftErfordernisseOhneVerhaeltnis uhaftKeinHindernis
  rw [← vernehmungW_eq_ja]
  cases l.antrag <;> cases l.dringenderTatverdacht <;> cases vernehmungW l <;>
    cases haftgrund l <;> cases l.verhaeltnismaessig <;>
    cases l.gelindereMittelGenuegen <;> cases l.andereHaftGenuegt <;> decide

/-- **Satz (Unzulässigkeit bleibt bei Verfeinerung, AP 177):** Ist die Untersuchungshaft schon bei offenen
    Voraussetzungen unzulässig (`unzulaessig g`), so bleibt sie bei jeder Verfeinerung (`Haftlage.Verfeinert`)
    unzulässig (mit einem Hindernis `g'`, das bei Verfeinerung einer früheren offenen Voraussetzung auf `nein`
    früher in der Prüfreihenfolge liegen kann); sie wird nie `zulaessig`, `voraussetzungenOffen` oder
    `verhaeltnismaessigkeitOffen`. -/
theorem uhaft_unzulaessig_bleibt {l l' : Haftlage} (g : Hindernis)
    (hv : l.Verfeinert l') (hg : pruefeUhaft l = .unzulaessig g) :
    (∃ g', pruefeUhaft l' = .unzulaessig g') ∧
    pruefeUhaft l' ≠ .zulaessig ∧
    pruefeUhaft l' ≠ .voraussetzungenOffen ∧
    pruefeUhaft l' ≠ .verhaeltnismaessigkeitOffen := by
  have hhg : haftgrund l' = haftgrund l := by
    rcases hv with ⟨hd, _, hfl, hvd, htb, hgo, hfw, hfv, _, _, _, _, _, _⟩
    simp [haftgrund, fluchtgefahrAnnehmbar, tatbegehungAnnehmbar, hd, hfl, hvd, htb, hgo, hfw, hfv]
  have hnot : ¬ uhaftKeinHindernis l := by
    intro hkh
    have hiff := uhaft_zulaessig_oder_offen_iff l
    by_cases ho : l.antrag = .offen ∨ l.dringenderTatverdacht = .offen ∨ vernehmungW l = .offen
    · have := hiff.2.2.mpr ⟨hkh, ho⟩
      rw [hg] at this; exact UhaftErgebnis.noConfusion this
    · have ha : l.antrag = .ja := by
        cases h1 : l.antrag with
        | ja => rfl
        | nein => exact absurd h1 hkh.1
        | offen => exact absurd (Or.inl h1) ho
      have ht : l.dringenderTatverdacht = .ja := by
        cases h1 : l.dringenderTatverdacht with
        | ja => rfl
        | nein => exact absurd h1 hkh.2.1
        | offen => exact absurd (Or.inr (Or.inl h1)) ho
      have hvw : vernehmungW l = .ja := by
        cases h1 : vernehmungW l with
        | ja => rfl
        | nein => exact absurd h1 hkh.2.2.1
        | offen => exact absurd (Or.inr (Or.inr h1)) ho
      have hvo : l.vernommen = .ja ∨ l.vernehmungUnmoeglich = true := (vernehmungW_eq_ja l).mp hvw
      have herf : uhaftErfordernisseOhneVerhaeltnis l :=
        ⟨ha, ht, hvo, hkh.2.2.2.1, hkh.2.2.2.2.2.1, hkh.2.2.2.2.2.2⟩
      cases hv0 : l.verhaeltnismaessig with
      | nein => exact hkh.2.2.2.2.1 hv0
      | ja =>
        have := hiff.1.mpr ⟨herf, hv0⟩
        rw [hg] at this; exact UhaftErgebnis.noConfusion this
      | offen =>
        have := hiff.2.1.mpr ⟨herf, hv0⟩
        rw [hg] at this; exact UhaftErgebnis.noConfusion this
  have hnot' : ¬ uhaftKeinHindernis l' := by
    intro hkh'
    apply hnot
    rcases hv with ⟨_, hvu, _, _, _, _, _, _, hgm, hah, ha, ht, hvn, hvh⟩
    have hvwm : Grundlagen.Wertung.Wertung.Verfeinert (vernehmungW l) (vernehmungW l') := by
      unfold vernehmungW
      rw [hvu]
      exact Grundlagen.Wertung.Wertung.oder_mono hvn (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    have noNein : ∀ {a b : Grundlagen.Wertung.Wertung},
        Grundlagen.Wertung.Wertung.Verfeinert a b → b ≠ .nein → a ≠ .nein := by
      intro a b hab hb ha'
      rw [ha'] at hab
      rcases hab with h1 | h1
      · exact Grundlagen.Wertung.Wertung.noConfusion h1
      · exact hb h1.symm
    exact ⟨noNein ha hkh'.1, noNein ht hkh'.2.1, noNein hvwm hkh'.2.2.1,
      hhg ▸ hkh'.2.2.2.1, noNein hvh hkh'.2.2.2.2.1, hgm ▸ hkh'.2.2.2.2.2.1,
      hah ▸ hkh'.2.2.2.2.2.2⟩
  have hiff' := uhaft_zulaessig_oder_offen_iff l'
  have hneZ : pruefeUhaft l' ≠ .zulaessig := by
    intro h1
    have h2 := hiff'.1.mp h1
    apply hnot'
    have hvw : vernehmungW l' = .ja := (vernehmungW_eq_ja l').mpr h2.1.2.2.1
    exact ⟨by simp [h2.1.1], by simp [h2.1.2.1], by simp [hvw],
      h2.1.2.2.2.1, by simp [h2.2], h2.1.2.2.2.2.1, h2.1.2.2.2.2.2⟩
  have hneVo : pruefeUhaft l' ≠ .voraussetzungenOffen := by
    intro h1; exact hnot' (hiff'.2.2.mp h1).1
  have hneVh : pruefeUhaft l' ≠ .verhaeltnismaessigkeitOffen := by
    intro h1
    have h2 := hiff'.2.1.mp h1
    apply hnot'
    have hvw : vernehmungW l' = .ja := (vernehmungW_eq_ja l').mpr h2.1.2.2.1
    exact ⟨by simp [h2.1.1], by simp [h2.1.2.1], by simp [hvw],
      h2.1.2.2.2.1, by simp [h2.2], h2.1.2.2.2.2.1, h2.1.2.2.2.2.2⟩
  refine ⟨?_, hneZ, hneVo, hneVh⟩
  cases hres : pruefeUhaft l' with
  | unzulaessig g' => exact ⟨g', rfl⟩
  | zulaessig => exact absurd hres hneZ
  | voraussetzungenOffen => exact absurd hres hneVo
  | verhaeltnismaessigkeitOffen => exact absurd hres hneVh

/-- **Satz (Zulässigkeit bleibt bei Verfeinerung, AP 177):** Steht die Zulässigkeit schon fest (etwa bei
    unmöglicher Vernehmung nach § 173 Abs 1 Satz 2 und offenem `vernommen`), bleibt sie bei jeder
    Verfeinerung (`Haftlage.Verfeinert`) zulässig. -/
theorem uhaft_zulaessig_bleibt {l l' : Haftlage}
    (hv : l.Verfeinert l') (hz : pruefeUhaft l = .zulaessig) :
    pruefeUhaft l' = .zulaessig := by
  have hhg : haftgrund l' = haftgrund l := by
    rcases hv with ⟨hd, _, hfl, hvd, htb, hgo, hfw, hfv, _, _, _, _, _, _⟩
    simp [haftgrund, fluchtgefahrAnnehmbar, tatbegehungAnnehmbar, hd, hfl, hvd, htb, hgo, hfw, hfv]
  have h1 := (uhaft_zulaessig_iff l).mp hz
  rcases hv with ⟨_, hvu, _, _, _, _, _, _, hgm, hah, ha, ht, hvn, hvh⟩
  have keepJa : ∀ {a b : Grundlagen.Wertung.Wertung},
      Grundlagen.Wertung.Wertung.Verfeinert a b → a = .ja → b = .ja := by
    intro a b hab ha'
    exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [ha'] using hab) (by decide)).symm
  apply (uhaft_zulaessig_iff l').mpr
  refine ⟨keepJa ha h1.1, keepJa ht h1.2.1, ?_, hhg ▸ h1.2.2.2.1, keepJa hvh h1.2.2.2.2.1,
    hgm ▸ h1.2.2.2.2.2.1, hah ▸ h1.2.2.2.2.2.2⟩
  rcases h1.2.2.1 with hvn1 | hvu1
  · exact Or.inl (keepJa hvn hvn1)
  · exact Or.inr (hvu ▸ hvu1)

/-- **Satz (offene Verhältnismäßigkeit, Untersuchungshaft, AP 177):** Ist die Untersuchungshaft bei offener
    Verhältnismäßigkeit schon unzulässig (`unzulaessig` mit irgendeinem Hindernis), so ist sie bei jeder
    Entscheidung der Wertung weder zulässig noch offen (`voraussetzungenOffen` oder
    `verhaeltnismaessigkeitOffen`). Die Wertung muss dann nicht entschieden werden. -/
theorem uhaft_offen_unzulaessig_bleibt (l : Haftlage) (w : Grundlagen.Wertung.Wertung) (g : Hindernis)
    (h : l.verhaeltnismaessig = .offen) (hg : pruefeUhaft l = .unzulaessig g) :
    pruefeUhaft { l with verhaeltnismaessig := w } ≠ .zulaessig ∧
    pruefeUhaft { l with verhaeltnismaessig := w } ≠ .voraussetzungenOffen ∧
    pruefeUhaft { l with verhaeltnismaessig := w } ≠ .verhaeltnismaessigkeitOffen := by
  have hv : l.Verfeinert { l with verhaeltnismaessig := w } :=
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      by rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
  exact (uhaft_unzulaessig_bleibt g hv hg).2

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
    Jahre; `antrag`, `dringenderTatverdacht`, `vernommen` und `verhaeltnismaessig` jeweils `ja`), und jedes
    Hindernis kommt einmal vor. -/
theorem beispiele_uhaft :
    let basis : Haftlage :=
      { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
        vernommen := .ja, fluchtgefahr := true, verhaeltnismaessig := .ja }
    pruefeUhaft basis = .zulaessig ∧
    pruefeUhaft { basis with antrag := .nein } = .unzulaessig .keinAntrag ∧
    pruefeUhaft { basis with dringenderTatverdacht := .nein } = .unzulaessig .keinDringenderTatverdacht ∧
    pruefeUhaft { basis with vernommen := .nein } = .unzulaessig .nichtVernommen ∧
    pruefeUhaft { basis with vernommen := .nein, vernehmungUnmoeglich := true } = .zulaessig ∧
    pruefeUhaft { basis with fluchtgefahr := false } = .unzulaessig .keinHaftgrund ∧
    pruefeUhaft { basis with verhaeltnismaessig := .nein } = .unzulaessig .unverhaeltnismaessig ∧
    pruefeUhaft { basis with gelindereMittelGenuegen := true } = .unzulaessig .gelindereMittel ∧
    pruefeUhaft { basis with andereHaftGenuegt := true } = .unzulaessig .andereHaft := by
  decide

/-- **Beispiel (offene Wertungen und Voraussetzungen, Untersuchungshaft, AP 177):** Ohne Angabe von
    `antrag`, `dringenderTatverdacht` oder `vernommen` bei vorhandenem Haftgrund ist das Ergebnis
    `voraussetzungenOffen` (nicht `zulaessig` und nicht `verhaeltnismaessigkeitOffen`). Liegen diese drei
    entschieden vor (`ja`), aber `verhaeltnismaessig` bleibt `offen`, ist das Ergebnis
    `verhaeltnismaessigkeitOffen`. Sichere Hindernisse (`antrag := nein`, `gelindereMittelGenuegen := true`,
    fehlender Haftgrund) greifen auch bei sonst offenen Feldern sofort (`uhaft_unzulaessig_bleibt`). Bei
    unmöglicher Vernehmung (§ 173 Abs 1 Satz 2) steht `zulaessig` auch bei offenem `vernommen` fest
    (`uhaft_zulaessig_bleibt`). -/
theorem uhaft_offen_beispiele :
    let entschieden : Haftlage :=
      { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
        vernommen := .ja, fluchtgefahr := true }
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true } = .voraussetzungenOffen ∧
    pruefeUhaft { entschieden with dringenderTatverdacht := .offen, verhaeltnismaessig := .ja }
      = .voraussetzungenOffen ∧
    pruefeUhaft entschieden = .verhaeltnismaessigkeitOffen ∧
    pruefeUhaft { entschieden with verhaeltnismaessig := .ja } = .zulaessig ∧
    pruefeUhaft { entschieden with verhaeltnismaessig := .nein } = .unzulaessig .unverhaeltnismaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := .nein }
      = .unzulaessig .keinAntrag ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true,
                  gelindereMittelGenuegen := true } = .unzulaessig .gelindereMittel ∧
    pruefeUhaft { entschieden with gelindereMittelGenuegen := true, verhaeltnismaessig := .nein }
      = .unzulaessig .unverhaeltnismaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
                  vernehmungUnmoeglich := true, fluchtgefahr := true, verhaeltnismaessig := .ja }
      = .zulaessig := by
  decide

/-- Die Sätze `uhaft_offen_unzulaessig_bleibt`, `uhaft_unzulaessig_bleibt` und `uhaft_zulaessig_bleibt`
    angewendet (Nicht-Leerheit der Annahmen mit echter Verfeinerung offener Felder). -/
example :
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := .nein,
                  verhaeltnismaessig := .ja } ≠ .zulaessig :=
  (uhaft_offen_unzulaessig_bleibt
    { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, antrag := .nein } .ja
    .keinAntrag rfl (by decide)).1

example :
    ∃ g', pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
                        vernommen := .ja, fluchtgefahr := true, gelindereMittelGenuegen := true,
                        verhaeltnismaessig := .ja } = .unzulaessig g' :=
  (uhaft_unzulaessig_bleibt .gelindereMittel
    (l := { drohung := .freiheitsstrafeMonate 12 120, fluchtgefahr := true, gelindereMittelGenuegen := true })
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
    (by decide)).1

example :
    pruefeUhaft { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
                  vernommen := .nein, vernehmungUnmoeglich := true, fluchtgefahr := true,
                  verhaeltnismaessig := .ja } = .zulaessig :=
  uhaft_zulaessig_bleibt
    (l := { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
            vernehmungUnmoeglich := true, fluchtgefahr := true, verhaeltnismaessig := .ja })
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide)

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
