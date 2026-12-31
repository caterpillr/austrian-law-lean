import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SbgGVBG.Urlaub

/-!
# Magistrats-Bedienstetengesetz Salzburg: Erholungsurlaub und Verfall (§§ 74 Abs 2, 3, 5 und 79 Abs 1 MBG)

Keine Rechtsauskunft. Siehe README.

Fassung: § 74 (`LSB40030047`), § 79 (`LSB40013847`), Gesetzesnummer `20000806` (Landesrecht Salzburg).

§ 1 Abs 1 erfasst alle Bediensteten; § 1 Abs 3 nimmt Vertragsbedienstete nach dem Theaterarbeitsgesetz, dem Hausbesorgergesetz, dem BUAG sowie Lehrlinge und Praktikanten aus (nicht im Modell geprüft). §§ 74 und 79 sind ohne Unterscheidung gefasst und gelten deshalb für die übrigen Gruppen (Lesart). Die Stunden gelten für Vollbeschäftigung; Teilbeschäftigung ist nicht modelliert.

Fassung (RIS, Abruf 31. Dezember 2026):
* § 74 Abs 2 in der Fassung ab 1. Jänner 2026 (`LSB40030047`): „Das Urlaubsausmaß beträgt bei Vollbeschäftigung in jedem Kalenderjahr
  200 Stunden. Das Urlaubsausmaß erhöht sich ab dem Kalenderjahr, in dem der 43. Geburtstag vor dem 1. Juli liegt, auf 240 Stunden.
  Liegt der 43. Geburtstag nach dem 30. Juni, erhöht sich das Urlaubsausmaß in diesem Kalenderjahr auf 220 Stunden und ab dem
  darauffolgenden Kalenderjahr auf 240 Stunden.“
* Fassungen 1. Jänner 2016 bis 31. Dezember 2025 (`LSB40017894`, `LSB40030039`): dieselben Stufen, aber nach dem 30. Juni erst ab dem
  Folgejahr 240 Stunden; im Geburtstagsjahr bleiben es 200. Vom 1. Jänner 2016 bis 31. Dezember 2025 keine 220-Stunden-Zwischenstufe.
* 2012 bis 2015 (`LSB40013842`): nach Dienstalter und Dienstklasse gestaffelt (200, 216, 240 Stunden): nicht modelliert, `none`.
* § 74 Abs 3 und 5 (Eintrittsjahr, Rundung auf ganze Stunden): gelesen in den Fassungen 1. Dezember 2025 (`LSB40030039`) und 1. Jänner
  2026 (`LSB40030047`); wortgleich. Bis 30. November 2025 (`LSB40017894`) enthielt Abs 3 einen zweiten Satz: „Hat das Dienstverhältnis
  in diesem Kalenderjahr ununterbrochen sechs Monate gedauert, gebührt der volle Erholungsurlaub.“
* § 219 Abs 4 Satz 2 (Übergang): Ein am Tag der Kundmachung bereits erworbener Anspruch von 216 bzw. 240 Stunden „bleibt jedenfalls gewahrt“.
  Das Modell kennt diesen Erwerb nicht; `stunden` mit `altanspruch = true` antwortet `none`.
* § 221 Abs 7 Satz 2 (`LSB40026314`, Übergang zur Fassung ab 1. Jänner 2016): „Bediensteten, die bis zum 1. Jänner 2016 bereits Urlaubsansprüche
  nach § 74 in der bis dahin geltenden Fassung erworben haben, bleibt das erhöhte Urlaubsausmaß auch nach dem Inkrafttreten des § 74
  Abs 2 in der Fassung des Gesetzes LGBl Nr 116/2015 gewahrt.“ Auch dieser Fall ist `altanspruch = true`.
* § 79 Abs 1 (Verfall) in der Fassung seit 1. September 2012 (`LSB40013847`), unverändert; keine frühere Fassung.

## Geltungsbeginn

Welche Stunden gelten, entscheidet das Kalenderjahr, für das der Urlaub gilt. Für 2026 und später gilt die Fassung mit 220 Stunden
im Zwischenjahr; für 2016 bis 2025 die ohne. Vor 2016 antwortet das Modell `none`.
`eintrittsStunden` hat kein Datum: Es setzt ein Dienstverhältnis voraus, das ab dem 1. Dezember 2025 begründet wird (§ 74 Abs 3 in den
gelesenen Fassungen); für frühere Eintritte ist das Ergebnis nicht verlässlich.

## Lesarten

* **Geburtstagsjahr und Monat:** Der 43. Geburtstag ist der Tag `Datum.geburtstag geb 43`. Ein 29. Februar fällt im Nichtschaltjahr auf
  den 28. Februar; beide Fälle liegen vor dem 1. Juli und sind gleich zu behandeln.
* **Rundung (§ 74 Abs 5):** „Ergeben sich bei der Ermittlung … Teile von Stunden, sind diese … aufzurunden.“ Der Text sagt nicht, ob der
  Gesamtbetrag oder jeder Monatsteil zu runden ist. Das Modell führt beide Lesarten (`Rundung.gesamt` und `Rundung.jeMonat`); die
  Lesart ist nicht entschieden und wird beim Aufruf gewählt. `Rundung.jeMonat` kann bei zwölf Monaten mehr ergeben als das
  Jahresausmaß (200 Stunden: 204); das ist eine Folge dieser Lesart, kein Befund zum Gesetz.
* **Verschiebungen (§ 79 Abs 2 bis 4):** Die Rechnung ist die des § 43 Gem-VBG (`SbgGVBG.Urlaub.verfallstag`): folgendes Jahr, 18 Monate
  nach dem Ende der Karenz, ein Jahr nach dem Ende einer längeren Verhinderung. Abs 2 nennt mehr Gründe als § 43 Abs 1 Gem-VBG
  (dienstlich, Krankheit, Unfall, Gebrechen, Beschäftigungsverbot), die Rechnung ist dieselbe. Treffen mehrere Gründe zu, gilt der
  späteste Tag (Lesart wie dort).
* **Verfall (§ 79 Abs 1):** Der Verfall tritt mit dem Ablauf des 31. Dezember des Folgejahres ein; am 31. Dezember selbst ist der
  Anspruch noch da.

## Spannungen

### Verfall des Urlaubs der Magistratsbediensteten auch ohne Aufforderung durch den Dienstgeber
**Art:** Unionsrecht

**Wortlaut:** § 79 Abs 1 MBG: „Der Anspruch auf Erholungsurlaub verfällt, wenn die oder der Bedienstete den Erholungsurlaub nicht bis
zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat.“ (`LSB40013847`)

**Rechtsprechung:** EuGH 6. November 2018, C-684/16 (Max-Planck-Gesellschaft), ECLI:EU:C:2018:874: Art. 7 RL 2003/88 und
Art. 31 Abs. 2 der Charta stehen einer Regelung entgegen, nach der der Anspruch ohne Antrag automatisch erlischt, ohne dass
geprüft wird, ob der Arbeitgeber den Arbeitnehmer durch angemessene Aufklärung tatsächlich in die Lage versetzt hat, den
Urlaub zu nehmen.

**Modell:** Für den Mindesturlaub von vier Wochen steht der Verfall nur fest, wenn der Dienstgeber zum Verbrauch aufgefordert und
auf den Verfall hingewiesen hat (`hingewirkt = .ja`), sonst `offen` (`sbgmbg_verfall_ohne_aufforderung`). Der darüber
hinausgehende Teil verfällt nach dem Wortlaut.

## Befunde

* **Die 220-Stunden-Stufe gibt es erst für das Geburtstagsjahr 2026 und später** (`zwischenjahr_vor_2026`): Wer 2025 den 43. Geburtstag
  nach dem 30. Juni hatte, hatte im Jahr 2025 noch 200 Stunden. Die Fassung ab 2026 ändert den Anspruch nur für Geburtstage ab 2026.
* **Die Rundung ändert das Ergebnis** (`eintritt_rundung_beispiel`): Bei 200 Stunden Jahresausmaß und drei Monaten ergeben sich nach
  Gesamtrundung 50, nach Monatsrundung 51 Stunden. Der Text entscheidet das nicht.
* **Bis zum Jahresende des Folgejahres verfällt nichts** (`verfall_vor_frist`): Abs 2 bis 4 können den Verfall nur hinausschieben, nie
  vorziehen. Beim Mindesturlaub hängt der Verfall zusätzlich am Hinwirken des Dienstgebers (siehe Spannungen); steht es nicht fest,
  antwortet das Modell `offen`.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: `Magistrats-Bedienstetengesetz Erholungsurlaub Stunden` und `Magistrats-Bedienstetengesetz Verfall
Erholungsurlaub` (Landesverwaltungsgericht, Rechtssätze). Keine Entscheidung zu § 74 Abs 2 oder § 79 Abs 1 MBG gefunden.

## Nicht modelliert

* § 74 Abs 1 (Anspruch in jedem Kalenderjahr): Rahmen ohne Zahl; die Rechtsfolge steckt in Abs 2.
* § 74 Abs 4 (Karenz, Außerdienststellung, ungerechtfertigte Abwesenheit kürzen das Kalenderjahr): eigener Baustein, die Zeiten sind Eingaben.
* § 74 Abs 6 (verlängerter Dienstplan) und § 75 (Behinderung): eigene Zuschläge, nicht hier.
* § 76 (Änderung des Ausmaßes, etwa bei herabgesetzter Wochendienstzeit) und § 91 Abs 7 (in Kalenderjahren, in denen die Freistellung
  einer Rahmenzeit verbraucht wird, Urlaub nur entsprechend der Dienstleistungszeit).
* § 77 (Beamtinnen und Beamte: ein unmittelbar vorangegangenes Vertragsbedienstetenverhältnis zur Stadt wird im ersten Kalenderjahr
  vorangesetzt und ändert die Rechnung nach § 74 Abs 3, die `eintrittsStunden` dann nicht abbildet).
* § 74 Abs 7 (Verbrauch tage- oder halbtageweise): keine Rechenregel über Stunden hinaus.
* Ob ein Verbrauch aus den Gründen des Abs 2 nicht möglich war (Tatsache, Eingabe).
* Die Fassungen 2012 bis 2015 mit Dienstalter und Dienstklasse.

-/
-- Modultabelle: §§ 74, 79 MBG (Erholungsurlaub, Verfall) | `stunden_beispiele`, `zwischenjahr_vor_2026`, `verfall_vor_frist`

namespace AustrianLawLean.SbgMBG.Urlaub

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Urlaubsausmaß in Stunden bei Vollbeschäftigung im Kalenderjahr `jahr` nach § 74 Abs 2 (Fassung ab 1. Jänner 2026 für
`jahr ≥ 2026`, Fassung 2016 bis 2025 sonst; `none` vor 2016, nicht gelesen).
Der 43. Geburtstag ist `Datum.geburtstag geb 43` (Grundlage `Lebensalter`); Jahr und Monat dieses Tages zählen. Vor dem 1. Juli (Monat ≤ 6): 240 ab diesem Jahr. Nach
dem 30. Juni: 200 im Geburtstagsjahr (Fassung 2016 bis 2025) bzw. 220 (ab 2026), 240 ab dem Folgejahr.
@nicht-modelliert 20000806/p74/abs1: Anspruch in jedem Kalenderjahr ohne Zahl; die Rechtsfolge steckt in Abs 2.
@nicht-modelliert 20000806/p74/abs4: Kürzung bei Karenzurlaub, Karenz, Außerdienststellung und unentschuldigter Abwesenheit; eigener Baustein.
@nicht-modelliert 20000806/p74/abs6: Anpassung an einen verlängerten Dienstplan; nicht gerechnet.
@nicht-modelliert 20000806/p74/abs7: Verbrauch tage- oder halbtageweise; keine Rechenregel.
@key 20000806/p74/abs2 -/
def stundenNeu (geb : Datum) (jahr : Nat) : Option Nat :=
  if jahr < 2016 then none
  else if (Datum.geburtstag geb 43).monat ≤ 6 then
    some (if (Datum.geburtstag geb 43).jahr ≤ jahr then 240 else 200)
  else if jahr < (Datum.geburtstag geb 43).jahr then some 200
  else if jahr = (Datum.geburtstag geb 43).jahr then some (if 2026 ≤ jahr then 220 else 200)
  else some 240

/-- Urlaubsausmaß nach § 74 Abs 2, mit dem Übergang des § 219 Abs 4 Satz 2: wer einen Anspruch von 216 oder 240 Stunden schon am Tag
der Kundmachung erworben hat (§ 219 Abs 4 Satz 2) oder bis 1. Jänner 2016 ein erhöhtes Ausmaß nach der früheren Fassung des § 74
erworben hat (§ 221 Abs 7 Satz 2), fällt nicht unter die Rechnung (`altanspruch = true`, `none`: nicht gerechnet).
@key 20000806/p74/abs2 -/
def stunden (geb : Datum) (jahr : Nat) (altanspruch : Bool) : Option Nat :=
  if altanspruch then none else stundenNeu geb jahr

/-- Die Rundung nach § 74 Abs 5. Der Text entscheidet nicht, ob der Gesamtbetrag oder jeder Monatsteil zu runden ist (siehe Kopf). -/
inductive Rundung where
  /-- Ein Zwölftel des Jahresausmaßes für alle Monate zusammen, dann auf ganze Stunden aufgerundet. -/
  | gesamt
  /-- Je begonnenem Monat ein auf ganze Stunden aufgerundetes Zwölftel. -/
  | jeMonat
  deriving DecidableEq, Repr

/-- Urlaub im Eintrittsjahr nach § 74 Abs 3: je begonnenem Monat ein Zwölftel des Jahresausmaßes, auf ganze Stunden gerundet
(§ 74 Abs 5). Die Rundungslesart ist eine Eingabe.
@key 20000806/p74/abs3
@key 20000806/p74/abs5 -/
def eintrittsStunden (r : Rundung) (jahresausmass monate : Nat) : Nat :=
  match r with
  | .gesamt => (jahresausmass * monate + 11) / 12
  | .jeMonat => ((jahresausmass + 11) / 12) * monate

/-- Die im Eintrittsjahr begonnenen Monate ab dem Tag des Beginns (ein Monat, der begonnen ist, zählt voll).
@key 20000806/p74/abs3 -/
def monateImEintrittsjahr (beginn : Datum) : Nat := 13 - beginn.monat

/-- Der Verfall nach § 79 Abs 1 bis 4 am Tag `d` für den Urlaub des Jahres `urlaubsjahr`. `nein`: bis zum Verfallstag (auch an ihm)
ist der Anspruch da. `grundAbs2`: der Verbrauch war aus dienstlichen Gründen, wegen Krankheit, Unfall, Gebrechen oder
Beschäftigungsverbot nicht möglich; `karenzEnde`: Ende einer Karenz, bei deren Beginn der Urlaub gebührte; `krankheitsEnde`: Ende
einer längeren Verhinderung, die den Verbrauch unmöglich machte. Mit EuGH C-684/16: gehört der Teil zu den ersten vier Wochen
(`mindesturlaub`), braucht `ja` zusätzlich, dass der Dienstgeber zum Verbrauch aufgefordert und auf den Verfall hingewiesen hat
(`hingewirkt = .ja`), sonst `offen`. Für Urlaubsjahre vor 2012 `offen` nach dem 31. Dezember des Folgejahres.
@key 20000806/p79/abs1
@key 20000806/p79/abs2
@key 20000806/p79/abs3
@key 20000806/p79/abs4 -/
def verfallen (urlaubsjahr : Nat) (d : Datum) (grundAbs2 : Bool) (karenzEnde krankheitsEnde : Option Datum)
    (mindesturlaub : Bool) (hingewirkt : Wertung) : Wertung :=
  if Datum.le d ⟨urlaubsjahr + 1, 12, 31⟩ then .nein
  else match AustrianLawLean.SbgGVBG.Urlaub.verfallstag urlaubsjahr grundAbs2 karenzEnde krankheitsEnde with
    | none => .offen
    | some ende =>
      if Datum.le d ende then .nein
      else if !mindesturlaub then .ja
      else match hingewirkt with
        | .ja => .ja
        | _ => .offen

/-! ## Beispiele und Sätze -/

/-- Nicht-Leerheit: Geburt 15. März 1983 (43 am 15. März 2026): 2025 200, 2026 240. Geburt 15. September 1983 (43 im September 2026):
2025 200, 2026 220, 2027 240. Geburt 15. September 1982 (43 im September 2025): 2025 200, 2026 240, vor 2016 nichts.
@key 20000806/p74/abs2 -/
theorem stunden_beispiele :
    stundenNeu ⟨1983, 3, 15⟩ 2025 = some 200 ∧ stundenNeu ⟨1983, 3, 15⟩ 2026 = some 240 ∧
    stundenNeu ⟨1983, 9, 15⟩ 2025 = some 200 ∧ stundenNeu ⟨1983, 9, 15⟩ 2026 = some 220 ∧
    stundenNeu ⟨1983, 9, 15⟩ 2027 = some 240 ∧
    stundenNeu ⟨1982, 9, 15⟩ 2025 = some 200 ∧ stundenNeu ⟨1982, 9, 15⟩ 2026 = some 240 ∧
    stundenNeu ⟨1982, 9, 15⟩ 2015 = none := by decide

/-- Das Zwischenjahr von 220 Stunden gibt es vor 2026 nicht: Geburtstag im zweiten Halbjahr 2025 ergibt dort 200 Stunden.
@key 20000806/p74/abs2 -/
theorem zwischenjahr_vor_2026 (geb : Datum) (jahr : Nat) (h16 : 2016 ≤ jahr) (hm : 7 ≤ (Datum.geburtstag geb 43).monat)
    (hj : (Datum.geburtstag geb 43).jahr = jahr) (h26 : jahr < 2026) :
    stundenNeu geb jahr = some 200 := by
  unfold stundenNeu
  repeat' split
  all_goals first | rfl | omega | simp_all

example : stundenNeu ⟨1982, 9, 15⟩ 2025 = some 200 :=
  zwischenjahr_vor_2026 _ _ (by decide) (by decide) (by decide) (by decide)

/-- Ab dem Folgejahr des 43. Geburtstags beträgt das Ausmaß 240 Stunden, in jeder Fassung ab 2016.
@key 20000806/p74/abs2 -/
theorem folgejahr_240 (geb : Datum) (jahr : Nat) (h16 : 2016 ≤ jahr) (hj : (Datum.geburtstag geb 43).jahr < jahr) :
    stundenNeu geb jahr = some 240 := by
  unfold stundenNeu
  repeat' split
  all_goals first | rfl | omega | simp_all

example : stundenNeu ⟨1983, 9, 15⟩ 2027 = some 240 :=
  folgejahr_240 _ _ (by decide) (by decide)

/-- Rundung: bei 200 Stunden und drei Monaten ergibt die Gesamtrundung 50, die Monatsrundung 51 Stunden. Der Text entscheidet das nicht.
@key 20000806/p74/abs5 -/
theorem eintritt_rundung_beispiel :
    eintrittsStunden .gesamt 200 3 = 50 ∧ eintrittsStunden .jeMonat 200 3 = 51 := by decide

/-- Ein Dienstverhältnis am 1. Dezember hat einen begonnenen Monat, am 1. Jänner zwölf. -/
theorem sbgmbg_monate_beispiele :
    monateImEintrittsjahr ⟨2026, 12, 1⟩ = 1 ∧ monateImEintrittsjahr ⟨2026, 1, 1⟩ = 12 := by decide

/-- Vor dem Jahresende des Folgejahres verfällt nichts: `nein`, unabhängig von Hemmung und Hinwirken.
@key 20000806/p79/abs1 -/
theorem verfall_vor_frist (j : Nat) (d : Datum) (h : Datum.le d ⟨j + 1, 12, 31⟩ = true) (g : Bool) (k m : Option Datum)
    (mind : Bool) (hin : Wertung) : verfallen j d g k m mind hin = .nein := by
  unfold verfallen
  simp [h]

example : verfallen 2026 ⟨2027, 6, 1⟩ false none none true .nein = .nein :=
  verfall_vor_frist _ _ (by decide) _ _ _ _ _

/-- Nicht-Leerheit: Urlaub 2026 verfällt am 1. Jänner 2028 ohne Verschiebung, wenn der Dienstgeber hingewirkt hat (`ja`); am
31. Dezember 2027 ist er noch da. Mit einem Grund nach Abs 2 erst nach dem 31. Dezember 2028; nach einer Karenz bis 30. Juni 2027
nach 18 Monaten (30. Dezember 2028); nach längerer Verhinderung bis 1. März 2028 ein Jahr später (1. März 2029).
@key 20000806/p79/abs1
@key 20000806/p79/abs2
@key 20000806/p79/abs3
@key 20000806/p79/abs4 -/
theorem sbgmbg_verfall_beispiele :
    verfallen 2026 ⟨2027, 12, 31⟩ false none none true .ja = .nein ∧ verfallen 2026 ⟨2028, 1, 1⟩ false none none true .ja = .ja ∧
    verfallen 2026 ⟨2028, 12, 31⟩ true none none false .ja = .nein ∧ verfallen 2026 ⟨2029, 1, 1⟩ true none none false .ja = .ja ∧
    verfallen 2026 ⟨2028, 12, 30⟩ false (some ⟨2027, 6, 30⟩) none false .ja = .nein ∧
    verfallen 2026 ⟨2028, 12, 31⟩ false (some ⟨2027, 6, 30⟩) none false .ja = .ja ∧
    verfallen 2026 ⟨2029, 3, 1⟩ false none (some ⟨2028, 3, 1⟩) false .ja = .nein ∧
    verfallen 2026 ⟨2029, 3, 2⟩ false none (some ⟨2028, 3, 1⟩) false .ja = .ja ∧
    verfallen 2010 ⟨2030, 1, 1⟩ false none none false .ja = .offen := by decide

/-- § 79 Abs 1 mit EuGH C-684/16: Ohne feststehende Aufforderung bleibt der Verfall des Mindesturlaubs offen; der Teil über vier
Wochen verfällt nach dem Wortlaut.
@key 20000806/p79/abs1 -/
theorem sbgmbg_verfall_ohne_aufforderung :
    verfallen 2026 ⟨2028, 1, 1⟩ false none none true .nein = .offen ∧ verfallen 2026 ⟨2028, 1, 1⟩ false none none true .offen = .offen ∧
    verfallen 2026 ⟨2028, 1, 1⟩ false none none false .nein = .ja := by decide

end AustrianLawLean.SbgMBG.Urlaub
