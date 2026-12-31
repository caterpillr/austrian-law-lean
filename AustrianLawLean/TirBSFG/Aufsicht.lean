import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Bergsportführergesetz: Aufsicht der Landesregierung über den Verband und ihre Fristen (§§ 30 Abs 2, 36)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 29. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 36 (`LTI40029016`, ab
21. Jänner 1998), § 30 Abs 2 (`LTI40051524`, ab 16. November 2024).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 36 Abs 2**: „Die Landesregierung ist berechtigt, die Einberufung der Landesversammlung und des Landesausschusses zu
  verlangen. Der Präsident hat einem solchen Verlangen binnen zwei Wochen nachzukommen.“
* **§ 36 Abs 3**: „Der Präsident des Tiroler Bergsportführerverbandes hat die Landesregierung von den Sitzungen der
  Landesversammlung und des Landesausschusses mindestens eine Woche vor der Sitzung schriftlich zu verständigen.“
* **§ 36 Abs 5** (Satz 2 und 3): „Die Landesregierung hat Beschlüsse, die diesem Gesetz widersprechen, innerhalb von sechs Wochen
  nach dem Einlangen der Mitteilung aufzuheben. Erfolgt keine Aufhebung, so wird der Beschluß mit dem Ablauf dieser Frist
  rechtswirksam.“
* **§ 36 Abs 7** (Satz 3 und 4): „Ein solcher Antrag muß binnen zwei Wochen nach der Durchführung der Wahl bei der Landesregierung
  eingebracht werden. Eine Aufhebung der Wahl von Amts wegen ist nach dem Ablauf von zwei Monaten nach ihrer Durchführung nicht
  mehr zulässig.“
* **§ 36 Abs 8** (Satz 2): „Nach fruchtlosem Ablauf dieser Frist kann die Landesregierung die erforderliche Maßnahme auf Kosten des
  Tiroler Bergsportführerverbandes treffen, wenn dies im Interesse des Landes oder des Tiroler Bergsportführerverbandes unbedingt
  erforderlich ist.“
* **§ 30 Abs 2**: „Der Präsident hat den Landesausschuß nach Bedarf und überdies binnen zwei Wochen dann einzuberufen, wenn
  mindestens vier Mitglieder dies verlangen.“

## Annahmen und Lesarten

1. **Fristende an freien Tagen**: Für den Antrag einer Partei an die Landesregierung (§ 36 Abs 7) rechnet das Modell mit
   `Grundlagen.GrundverkehrFrist.antragsfrist` (§ 33 Abs 2 AVG oder Art 5 EuFrÜb, offen, wo sie abweichen). `eingebracht` ist der
   für die Frist maßgebliche Tag (bei Postsendung an die zuständige Stelle zählt der Postlauf nach § 33 Abs 3 AVG nicht). Ob
   Art 5 EuFrÜb wegen der österreichischen Erklärung für Wahlen zu gesetzlichen beruflichen Interessenvertretungen ausscheidet,
   ändert nichts, soweit § 33 Abs 2 AVG denselben Tag liefert.
2. **Fristen der Landesregierung** (§ 36 Abs 5 und 7): Ob ein Ende an einem freien Tag rückt, ist offen (`behoerdenfrist`).
3. **Fristen des Präsidenten** (§§ 30 Abs 2, 36 Abs 2): Kein Verfahren vor einer Behörde; die Verschiebung am freien Tag ist offen
   (`endeMitOderOhne`), die Unterbrechungen vom Frühjahr 2020 (COVID-19-VwBG) wirken auf diese Pflichten nicht (Lesart).
4. **Vorlauf (§ 36 Abs 3)**: ‚Mindestens eine Woche vor der Sitzung‘ ist rückwärts berechnet; fällt der siebte Tag davor auf einen
   freien Tag, ist zwischen dem vorangehenden Werktag und diesem Tag `offen` (`Fristfunktion.rueckwaertsBehoerde`).
5. **Beschlüsse, die nicht Satzung oder Mitgliedsbeitrag betreffen**: Für sie nennt § 36 Abs 5 Satz 5 keine Frist. Nur
   Satzungs- und Beitragsbeschlüsse werden mit dem Ablauf der sechs Wochen wirksam (Satz 1 bis 4 sprechen nur von ihnen, Lesart).
6. **Wahlanfechtung**: Ob die Rechtswidrigkeit erwiesen und von Einfluss war, sind Wertungen. Anträge stellen nur bei der Wahl
   anwesende Wahlberechtigte; von Amts wegen geht es auch ohne Antrag.

## Befunde

* Für die Aufhebung gesetzwidriger Beschlüsse, die nicht Satzung oder Beitrag betreffen, nennt § 36 Abs 5 keine Frist.

## Geltungsbeginn

§ 36 gilt unverändert seit 21. Jänner 1998 (Fassung im RIS). Gerechnet wird erst ab dem 1. Jänner 2000 (Tageszählung der
Fristbausteine); für frühere Ereignisse sind die Funktionen `offen`. § 30 Abs 2 gilt im modellierten Wortlaut seit 16. November 2024 (`einberufungVerlangtMitglieder`
gibt davor `offen`).

## Rechtsprechung

Abfragen `judikatur "BergsportführerG Tir 1998"` und `"BergsportführerG Tir"` (Vwgh, Lvwg, Vfgh, Justiz, 29. 12. 2026): kein Treffer
zu §§ 30 oder 36.

## Nicht modelliert

* **§ 36 Abs 1 und 6**: Aufsichtsmaßstab und Auskunftsrecht. **Abs 4**: Vertreter der Landesregierung mit beratender Stimme.
* **§ 36 Abs 8 Satz 1**: Setzen der Frist (die gesetzte Frist ist Eingabe).

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p36@LTI40029016/abs1/satz1-2: Aufsichtsmaßstab
@nicht-modelliert 10000261/p36@LTI40029016/abs4/satz1-2: Teilnahme eines Vertreters
@nicht-modelliert 10000261/p36@LTI40029016/abs5/satz4: Bestätigung des Wirksamwerdens auf Verlangen
@nicht-modelliert 10000261/p36@LTI40029016/abs5/satz5: sonstige gesetzwidrige Beschlüsse sind aufzuheben, ohne Frist und ohne Rechnung
@nicht-modelliert 10000261/p36@LTI40029016/abs6/satz1-2: Informationsrecht
@nicht-modelliert 10000261/p36@LTI40029016/abs7/satz1: Mitteilung des Wahlergebnisses
@nicht-modelliert 10000261/p36@LTI40029016/abs8/satz1: Setzen der Frist
-/

-- Modultabelle: §§ 30 Abs 2, 36 Tiroler Bergsportführergesetz (Aufsicht über den Verband, Fristen) | `wahlanfechtung_zwei_wochen`, `aufhebung_fristgerecht_oder_spaet`

namespace AustrianLawLean.TirBSFG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist endeMitOderOhne)

/-- Erster Tag, für den gerechnet wird. § 36 gilt seit 21. Jänner 1998, die Tageszählung der Fristbausteine beginnt aber erst 2000:
davor `offen`. -/
def ab36 : Datum := ⟨2000, 1, 1⟩

/-- Erster Tag der gelesenen Fassung des § 30. -/
def ab30 : Datum := ⟨2024, 11, 16⟩

/-! ## Einberufung auf Verlangen -/

/-- § 36 Abs 2 Satz 2 und § 30 Abs 2: Ist eine Einberufung am Tag `tag` binnen zwei Wochen nach dem Verlangen? `verlangtAm` ist der
Tag des Verlangens. -/
def einberufungBinnenZweiWochen (verlangtAm tag : Datum) : Wertung :=
  if verlangtAm.lt ab36 || tag.lt ab36 then .offen
  else (endeMitOderOhne (verlangtAm.plusTage 14)).rechtzeitig tag.toTag

/-- § 36 Abs 2: Einberufung nach Verlangen der Landesregierung.

@key 10000261/p36@LTI40029016/abs2/satz1-2 -/
def einberufungVerlangtLandesregierung (verlangtAm einberufenAm : Datum) : Wertung :=
  if verlangtAm.lt ab36 || einberufenAm.lt verlangtAm then .offen else einberufungBinnenZweiWochen verlangtAm einberufenAm

/-- § 30 Abs 2: Einberufung des Landesausschusses, wenn mindestens vier Mitglieder dies verlangen. Unter vier Verlangenden ordnet
der Absatz keine Frist an: `none`, nicht `nein` (das hieße ‚verspätet‘).

@key 10000261/p30@LTI40051524/abs2 -/
def einberufungVerlangtMitglieder (verlangende : Nat) (verlangtAm einberufenAm : Datum) : Option Wertung :=
  if verlangende < 4 then none
  else if verlangtAm.lt ab30 || einberufenAm.lt verlangtAm then some .offen
  else some (einberufungBinnenZweiWochen verlangtAm einberufenAm)

/-! ## Verständigung vor Sitzungen -/

/-- § 36 Abs 3: Ist die schriftliche Verständigung am Tag `verstaendigt` mindestens eine Woche vor der Sitzung?

@key 10000261/p36@LTI40029016/abs3 -/
def verstaendigungRechtzeitig (sitzung verstaendigt : Datum) : Wertung :=
  if sitzung.lt ab36 then .offen
  else (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (sitzung.toTag - 7)).rechtzeitig verstaendigt.toTag

/-! ## Aufhebung von Beschlüssen -/

/-- § 36 Abs 5 Satz 2: Sind für die Aufhebung eines gesetzwidrigen Beschlusses über Satzung oder Mitgliedsbeitrag am Tag `tag` noch
die sechs Wochen offen? `einlangen` ist der Tag des Einlangens der Mitteilung.

@key 10000261/p36@LTI40029016/abs5/satz1-2 -/
def aufhebungNochOffen (einlangen tag : Datum) : Wertung :=
  if einlangen.lt ab36 then .offen else behoerdenfrist einlangen (einlangen.plusTage 42) tag

/-- § 36 Abs 5 Satz 3: Ist ein Satzungs- oder Beitragsbeschluss am Tag `tag` rechtswirksam, wenn die Landesregierung ihn nicht
aufgehoben hat (`aufgehobenAm = none`)? Er wird mit Ablauf der Frist wirksam; während der Frist ist er es nicht. Eine
fristgerechte Aufhebung verhindert das. Was eine spätere oder an einem offenen Tag erfolgte Aufhebung an einem schon wirksamen
Beschluss ändert, sagt Abs 5 nicht: ab ihrem Tag `offen`.

@key 10000261/p36@LTI40029016/abs5/satz3 -/
def beschlussWirksam (einlangen tag : Datum) (aufgehobenAm : Option Datum) : Wertung :=
  let ohne : Wertung := match aufhebungNochOffen einlangen tag with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen
  match aufgehobenAm with
  | none => ohne
  | some a =>
    match aufhebungNochOffen einlangen a with
    | .ja => .nein
    | _ => if tag.lt a then ohne else .offen

/-! ## Wahlen -/

/-- § 36 Abs 7 Satz 2 und 3: Ist der Antrag eines bei der Wahl anwesenden Wahlberechtigten rechtzeitig eingebracht?

@key 10000261/p36@LTI40029016/abs7/satz3 -/
def antragRechtzeitig (wahl eingebracht : Datum) : Wertung :=
  if wahl.lt ab36 || eingebracht.lt wahl then .offen else antragsfrist wahl (wahl.plusTage 14) eingebracht

/-- § 36 Abs 7 Satz 4: Kann die Wahl am Tag `tag` noch von Amts wegen aufgehoben werden (Zeitgrenze von zwei Monaten)?

@key 10000261/p36@LTI40029016/abs7/satz4 -/
def amtswegigNochZeitlich (wahl tag : Datum) : Wertung :=
  if wahl.lt ab36 || tag.lt wahl then .offen else behoerdenfrist wahl (wahl.plusMonate 2) tag

/-- Ein Aufhebungsgrund und der Weg dahin (Antrag oder von Amts wegen). -/
inductive Weg where
  /-- Antrag eines bei der Wahl anwesenden Wahlberechtigten, eingebracht an diesem Tag. -/
  | antrag (eingebracht : Datum) (anwesendUndWahlberechtigt : Bool)
  /-- Von Amts wegen, Entscheidung an diesem Tag. -/
  | vonAmtsWegen (tag : Datum)

/-- § 36 Abs 7: Ist die Wahl für ungültig zu erklären? Nötig sind Rechtswidrigkeit des Wahlverfahrens, erwiesen, und Einfluss auf
das Ergebnis, dazu ein zulässiger Weg.

@key 10000261/p36@LTI40029016/abs7/satz2 -/
def wahlUngueltig (wahl : Datum) (erwiesen einfluss : Wertung) : Weg → Wertung
  | .antrag e a => if a then (erwiesen.und einfluss).und (antragRechtzeitig wahl e) else .nein
  | .vonAmtsWegen t => (erwiesen.und einfluss).und (amtswegigNochZeitlich wahl t)

/-! ## Ersatzvornahme (Abs 8) -/

/-- § 36 Abs 8: Darf die Landesregierung die Maßnahme selbst auf Kosten des Verbands treffen? Nur nach fruchtlosem Ablauf der
gesetzten Frist und wenn es im Interesse unbedingt erforderlich ist (notwendige Bedingungen; `ja` heißt: Abs 8 steht nicht
entgegen).

@key 10000261/p36@LTI40029016/abs8/satz2 -/
def ersatzvornahme (fristAbgelaufenFruchtlos : Bool) (erforderlich : Wertung) : Wertung :=
  if !fristAbgelaufenFruchtlos then .nein else erforderlich

/-! ## Sätze -/

/-- Zwei Wochen für die Einberufung: am 14. Tag ja, am 16. nein (Verlangen am Montag, 1. Juni 2026). -/
theorem tirbsfg_einberufung_grenze :
    einberufungVerlangtLandesregierung ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧
    einberufungVerlangtLandesregierung ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein ∧
    einberufungVerlangtMitglieder 4 ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    einberufungVerlangtMitglieder 3 ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = none ∧
    einberufungVerlangtMitglieder 4 ⟨2024, 1, 1⟩ ⟨2024, 1, 2⟩ = some .offen ∧
    einberufungVerlangtLandesregierung ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .offen := by
  decide +kernel

/-- Verständigung eine Woche vorher: Bei einer Sitzung am Montag, 15. Juni 2026 ist der 8. Juni rechtzeitig und der 9. zu spät.
Fällt der siebte Tag davor auf einen Sonntag (Sitzung am 14. Juni), ist er offen, der Freitag davor noch rechtzeitig. -/
theorem tirbsfg_verstaendigung_grenze :
    verstaendigungRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 8⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 9⟩ = .nein ∧
    verstaendigungRechtzeitig ⟨2026, 6, 14⟩ ⟨2026, 6, 5⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2026, 6, 14⟩ ⟨2026, 6, 7⟩ = .offen ∧
    verstaendigungRechtzeitig ⟨2026, 6, 14⟩ ⟨2026, 6, 8⟩ = .nein := by
  decide +kernel

/-- Sechs Wochen: Die Mitteilung langt am Montag, 1. Juni 2026 ein; bis 13. Juli kann noch aufgehoben werden, danach ist der
Beschluss wirksam. -/
theorem sechs_wochen :
    aufhebungNochOffen ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ = .ja ∧
    aufhebungNochOffen ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ = .nein ∧
    beschlussWirksam ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ none = .nein ∧
    beschlussWirksam ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ none = .ja := by
  decide +kernel

/-- Fristgerecht aufgehoben: nicht wirksam. Erst im September aufgehoben: bis dahin wirksam, danach offen. -/
theorem aufhebung_fristgerecht_oder_spaet :
    beschlussWirksam ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ (some ⟨2026, 7, 13⟩) = .nein ∧
    beschlussWirksam ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 9, 1⟩) = .ja ∧
    beschlussWirksam ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ (some ⟨2026, 9, 1⟩) = .offen := by
  decide +kernel

/-- Wahlanfechtung: zwei Wochen ab der Wahl (Wahl am Montag, 1. Juni 2026: bis 15. Juni). -/
theorem wahlanfechtung_zwei_wochen :
    antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧ antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein := by
  decide +kernel

/-- Fällt das Ende auf einen Samstag (Wahl am 30. Mai 2026), zählt nach § 33 Abs 2 AVG der Montag, 15. Juni. -/
theorem wahlanfechtung_samstag :
    antragRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 15⟩ = .ja ∧ antragRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 16⟩ = .nein := by
  decide +kernel

/-- Von Amts wegen nach zwei Monaten nicht mehr (Wahl am 1. Juni 2026: bis 1. August, einem Samstag, offen bis 3. August). -/
theorem amtswegig_zwei_monate :
    amtswegigNochZeitlich ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ = .ja ∧ amtswegigNochZeitlich ⟨2026, 6, 1⟩ ⟨2026, 8, 3⟩ = .offen ∧
    amtswegigNochZeitlich ⟨2026, 6, 1⟩ ⟨2026, 8, 4⟩ = .nein := by
  decide +kernel

/-- Ein Tag vor dem Ereignis ist keine Antwort auf dieses Ereignis: `offen`. -/
theorem vor_dem_ereignis_offen :
    antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = .offen ∧ amtswegigNochZeitlich ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = .offen ∧
    einberufungVerlangtLandesregierung ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = .offen ∧
    einberufungVerlangtMitglieder 4 ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = some .offen := by
  decide +kernel

/-- Ohne Berechtigung zum Antrag gibt es auf Antrag keine Aufhebung. -/
theorem antrag_ohne_berechtigung (w e : Datum) (x y : Wertung) : wahlUngueltig w x y (.antrag e false) = .nein := rfl

/-- Erwiesen, von Einfluss und rechtzeitig: ungültig. Fehlt der Einfluss, nicht. -/
theorem wahl_ungueltig_beispiele :
    wahlUngueltig ⟨2026, 6, 1⟩ .ja .ja (.antrag ⟨2026, 6, 15⟩ true) = .ja ∧
    wahlUngueltig ⟨2026, 6, 1⟩ .ja .nein (.antrag ⟨2026, 6, 15⟩ true) = .nein ∧
    wahlUngueltig ⟨2026, 6, 1⟩ .ja .ja (.antrag ⟨2026, 6, 16⟩ true) = .nein ∧
    wahlUngueltig ⟨2026, 6, 1⟩ .ja .ja (.vonAmtsWegen ⟨2026, 7, 1⟩) = .ja ∧
    wahlUngueltig ⟨2026, 6, 1⟩ .offen .ja (.vonAmtsWegen ⟨2026, 7, 1⟩) = .offen := by
  decide +kernel

/-- Ersatzvornahme genau dann `ja`, wenn die Frist fruchtlos abgelaufen und die Erforderlichkeit bejaht ist. -/
theorem ersatzvornahme_gdw (f : Bool) (w : Wertung) : ersatzvornahme f w = .ja ↔ f = true ∧ w = .ja := by
  cases f <;> cases w <;> decide

example : ersatzvornahme false .ja = .nein ∧ ersatzvornahme true .ja = .ja := by decide

end AustrianLawLean.TirBSFG.Aufsicht
