import AustrianLawLean.JGG.Diversion
import AustrianLawLean.StPO.AntragEinstellung

/-!
# Schuldspruch ohne Strafe, Vorbehalt der Strafe und vorzeitige Beendigung (§§ 12, 13, 14, 15, 16, 18 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 12 (`NOR12034437`), § 13 (`NOR12034438`), § 14 (`NOR12040885`), § 15 (`NOR40177400`), § 16 (`NOR12034441`), § 18 (`NOR12034443`).

Frühere Fassung zum Vergleich: § 15 (`NOR12034440`, bis 31. Dezember 2015).

Zitate:
* **§ 12 JGG 1988** (`NOR12034437`):
  * § 12 Abs 1: „Wäre wegen einer Jugendstraftat nur eine geringe Strafe zu verhängen, so hat das Gericht von einem Strafausspruch abzusehen, wenn anzunehmen ist, daß der Schuldspruch allein genügen werde, um den Rechtsbrecher von weiteren strafbaren Handlungen abzuhalten.“
  * § 12 Abs 2: „Das Absehen vom Ausspruch einer Strafe ist im Urteil zu begründen und vertritt den Ausspruch über die Strafe (§ 260 Abs. 1 Z 3 StPO).“
* **§ 13 JGG 1988** (`NOR12034438`):
  * § 13 Abs 1 Satz 1: „Der Ausspruch der wegen einer Jugendstraftat zu verhängenden Strafe ist für eine Probezeit von einem bis zu drei Jahren vorzubehalten, wenn anzunehmen ist, daß der Schuldspruch und die Androhung des Strafausspruchs allein oder in Verbindung mit anderen Maßnahmen genügen werden, um den Rechtsbrecher von weiteren strafbaren Handlungen abzuhalten.“
  * § 13 Abs 1 Satz 2: „Die Probezeit beginnt mit Eintritt der Rechtskraft des Urteils.“
  * § 13 Abs 2 Satz 1: „Die Entscheidung, daß der Ausspruch der Strafe vorbehalten und eine Probezeit bestimmt wird, ist in das Urteil aufzunehmen und zu begründen.“
  * § 13 Abs 2 Satz 2: „Sie vertritt den Ausspruch über die Strafe (§ 260 Abs. 1 Z 3 StPO).“
  * § 13 Abs 3: „Das Gericht hat den Verurteilten über den Sinn des Schuldspruchs unter Vorbehalt der Strafe zu belehren und ihm, sobald die Entscheidung darüber rechtskräftig geworden ist, eine Urkunde zuzustellen, die in einfachen Worten den wesentlichen Inhalt der Entscheidung, die ihm auferlegten Verpflichtungen und die Gründe angibt, derentwegen eine Strafe nachträglich ausgesprochen werden kann.“
* **§ 14 JGG 1988** (`NOR12040885`):
  * § 14: „Bei der Anwendung der §§ 6, 12 und 13 ist auch zu berücksichtigen, ob aus besonderen Gründen die Durchführung des Strafverfahrens oder der Ausspruch einer Strafe unerläßlich erscheint, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“
* **§ 15 JGG 1988** (`NOR40177400`):
  * § 15 Abs 1 Satz 1: „Wird der Rechtsbrecher wegen einer vor Ablauf der Probezeit begangenen strafbaren Handlung neuerlich verurteilt, so ist die Strafe auszusprechen, wenn dies in Anbetracht der Verurteilung zusätzlich zu dieser geboten erscheint, um den Rechtsbrecher von weiteren strafbaren Handlungen abzuhalten.“
  * § 15 Abs 1 Satz 2: „Die Strafe kann auch ausgesprochen werden, wenn der Rechtsbrecher während der Probezeit eine Weisung des Gerichtes trotz förmlicher Mahnung aus bösem Willen nicht befolgt oder sich beharrlich dem Einfluß des Bewährungshelfers entzieht und dies nach den Umständen geboten erscheint, um den Rechtsbrecher von der Begehung strafbarer Handlungen abzuhalten.“
  * § 15 Abs 2: „Wird im Falle des Abs. 1 keine Strafe ausgesprochen, so hat das Gericht zu prüfen, ob bereits verfügte Maßnahmen beizubehalten oder andere Maßnahmen zu treffen sind.“
  * § 15 Abs 3 Satz 1: „Ein nachträglicher Strafausspruch muß spätestens innerhalb von sechs Monaten nach Ablauf der Probezeit oder nach Beendigung eines bei deren Ablauf gegen den Rechtsbrecher anhängigen Strafverfahrens erfolgen.“
  * § 15 Abs 3 Satz 2: „Daß von der Verhängung einer Strafe endgültig abgesehen wird, hat das Gericht mit Beschluß auszusprechen.“
* **§ 16 JGG 1988** (`NOR12034441`):
  * § 16 Abs 1 Satz 1: „Der nachträgliche Ausspruch der Strafe bedarf eines Antrages der Staatsanwaltschaft.“
  * § 16 Abs 1 Satz 2: „Über diesen Antrag entscheidet in den Fällen einer neuerlichen Verurteilung das in diesem Verfahren erkennende Gericht (§ 494a StPO), sonst das Gericht, das in erster Instanz erkannt hat, nach mündlicher Verhandlung durch Urteil.“
  * § 16 Abs 1 Satz 3: „Die Verhandlung und das Urteil haben sich insoweit auf die Frage der Strafe und die Gründe für ihren nachträglichen Ausspruch oder dessen Unterbleiben zu beschränken.“
  * § 16 Abs 2: „Gegen die Abweisung des Antrages, die Strafe nachträglich auszusprechen, stehen der Staatsanwaltschaft dieselben Rechtsmittel zu wie gegen den Ausspruch der Strafe.“
* **§ 18 JGG 1988** (`NOR12034443`):
  * § 18 Satz 1: „Das Gericht kann die Probezeit nach einem Schuldspruch unter Vorbehalt der Strafe, nach einer bedingten Strafnachsicht oder einer bedingten Entlassung aus einer wegen einer Jugendstraftat verhängten Freiheitsstrafe nach Ablauf von mindestens einem Jahr vorzeitig beenden und das Absehen vom Strafausspruch, die bedingte Strafnachsicht oder die bedingte Entlassung für endgültig erklären, wenn neue Tatsachen bekräftigen, daß der Verurteilte keine weiteren strafbaren Handlungen begehen werde.“
  * § 18 Satz 2: „Vor der Beschlußfassung ist der Bewährungshelfer zu hören.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0106273**: Ob der Schuldspruch allein (§ 12 Abs 1) oder nur unter Vorbehalt der Strafe (§ 13 Abs 1) genügt, ist eine Ermessensentscheidung.
* **OGH RS0096655**: Ein Schuldspruch ohne Strafe nach § 12 Abs 1 ist endgültig; ein nachträglicher Strafausspruch nach §§ 15, 16 ist nicht möglich.
* **OGH RS0086993**, **RS0086990**: Die Probezeit nach § 13 Abs 1 kann nicht verlängert werden.
* **OGH RS0086998**, **RS0075175**: Ein zweiter nachträglicher Strafausspruch ist gesetzwidrig.
* **OGH RS0108372**: Bei neuerlicher Verurteilung wird die nachträgliche Strafe gemeinsam mit der neuen bemessen (§ 494a Abs 1 Z 3 StPO; nicht modelliert).
* **OGH RS0086987**: Ein Urteil mit Vorbehalt der Strafe ist für §§ 31, 40 StGB nicht heranzuziehen (nicht modelliert).
* **OGH RS0106210**: Wiederholte Überfälle in Banden schlossen eine vorläufige Einstellung aus spezial- und generalpräventiven Gründen aus (Einzelfall, nicht modelliert).

## Spannungen

* § 15 Abs 3 Satz 1 nennt eine Frist »nach Ablauf der Probezeit oder nach Beendigung eines bei deren Ablauf anhängigen Strafverfahrens«. Bei anhängigem Verfahren nimmt das Modell dessen Ende als Anker.
* Ob die Frist des § 15 Abs 3 auf den nächsten Werktag verschoben wird (§ 84 Abs 1 Z 5 StPO), sagt § 15 nicht: `strafausspruchRechtzeitig` antwortet dazwischen `offen`.
* § 15 Abs 1 Satz 2 sagt »auch«, ohne eine neuerliche Verurteilung zu verlangen. Das Modell führt Satz 2 daher als eigene Funktion.

## Annahmen

* Alter in vollendeten Jahren; die richterlichen Prognosen sind Eingaben. Die Funktionen für §§ 12 und 13 gelten ab 1. Juli 2001 (vorher andere Altersgrenze) und für junge Erwachsene ab 1. Jänner 2016 (§ 19 Abs 2).

## Nicht modelliert

* Die Belehrungs-, Begründungs- und Urkundenvorschriften als Verfahrensschritte; § 494a StPO; die Fassungen vor den genannten Tagen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13, 14, 15, 16, 18 JGG 1988, OGH RS0096655, RS0086993, RS0075175 | `jggStufe_reihenfolge`, `jggProbezeit13_grenzen`, `jggFrist15_beispiel`

namespace AustrianLawLean.JGG.Schuldspruch

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende StPO.AntragEinstellung
open AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Diversion

/-- Gilt die materielle Sonderregel (§§ 12, 13, 18) persönlich: Jugendstraftat ab 1. Juli 2001, über § 19 Abs 2 Tat vor dem 21. Geburtstag ab 1. Jänner 2016. -/
def persoenlich (alterBeiTat : Nat) (entscheidung : Datum) : Bool :=
  istJugendlich alterBeiTat || (istJungerErwachsener alterBeiTat && gilt .bgbl154_2015 entscheidung)

/-! ## § 12: Schuldspruch ohne Strafe -/

/-- § 12 Abs 1: Muss das Gericht vom Strafausspruch absehen? Nur eine geringe Strafe zu verhängen, Schuldspruch allein genügt, mit § 14. `none`: Entscheidung vor dem 1. Juli 2001.
    @key p12/abs1 -/
def schuldspruchOhneStrafe12 (alterBeiTat : Nat) (entscheidung : Datum) (nurGeringeStrafe schuldspruchGenuegt unerlaesslichFuerAndere : Wertung) : Option Wertung :=
  if !gilt .bgbl19_2001 entscheidung then none
  else some (if !persoenlich alterBeiTat entscheidung then .nein
    else beruecksichtigen14 unerlaesslichFuerAndere (Wertung.und nurGeringeStrafe schuldspruchGenuegt))

/- @nicht-modelliert p12/abs2: Begründungs- und Formvorschrift für das Urteil. -/

/-! ## § 13: Schuldspruch unter Vorbehalt der Strafe -/

/-- § 13 Abs 1 Satz 1: Muss der Strafausspruch vorbehalten werden? Schuldspruch und Androhung (allein oder mit Maßnahmen) genügen, mit § 14. `none`: Entscheidung vor dem 1. Juli 2001.
    @key p13/abs1/satz1 -/
def vorbehalt13 (alterBeiTat : Nat) (entscheidung : Datum) (androhungGenuegt unerlaesslichFuerAndere : Wertung) : Option Wertung :=
  if !gilt .bgbl19_2001 entscheidung then none
  else some (if !persoenlich alterBeiTat entscheidung then .nein
    else beruecksichtigen14 unerlaesslichFuerAndere androhungGenuegt)

/-- § 13 Abs 1 Satz 1: Zulässige Probezeit von ein bis drei Jahren (in Monaten).
    @key p13/abs1/satz1 -/
def probezeit13Zulaessig (monate : Nat) : Bool := decide (12 ≤ monate) && decide (monate ≤ 36)

/-- **Satz (§ 13 Abs 1):** Grenzen an beiden Seiten. -/
theorem jggProbezeit13_grenzen :
    probezeit13Zulaessig 11 = false ∧ probezeit13Zulaessig 12 = true ∧ probezeit13Zulaessig 36 = true ∧ probezeit13Zulaessig 37 = false := by
  decide

/-- § 13 Abs 1 Satz 2: Die Probezeit beginnt mit der Rechtskraft; ihr Ende nach `monate` Monaten.
    @key p13/abs1/satz2 -/
def probezeitEnde13 (rechtskraft : Datum) (monate : Nat) : Datum := rechtskraft.plusMonate monate

/- @nicht-modelliert p13/abs2/satz1: Aufnahme und Begründung im Urteil. -/
/- @nicht-modelliert p13/abs2/satz2: Formvorschrift: ersetzt den Ausspruch über die Strafe. -/
/- @nicht-modelliert p13/abs3: Belehrung und Urkunde an den Verurteilten; Verfahrensschritte ohne eigene Entscheidung. -/

/-! ## Die Reihenfolge der milderen Sanktionen -/

/-- Welche Sanktion nach §§ 12 und 13 in Betracht kommt. -/
inductive Stufe where
  | schuldspruchOhneStrafe | vorbehaltDerStrafe | strafausspruch | offen
  deriving DecidableEq, Repr

/-- §§ 12 und 13 (Absehen von der Verfolgung nach § 6 und Diversion nach § 7 gehen dem Verfahren vor, `JGG.Diversion`): § 12 geht § 13 vor; erst wenn beides verneint ist, folgt der Strafausspruch. -/
def stufe (ohneStrafe vorbehalt : Wertung) : Stufe :=
  match ohneStrafe, vorbehalt with
  | .ja, _ => .schuldspruchOhneStrafe
  | .nein, .ja => .vorbehaltDerStrafe
  | .nein, .nein => .strafausspruch
  | _, _ => .offen

/-- **Satz:** § 12 geht vor; ein Strafausspruch folgt nur, wenn beide verneint sind. -/
theorem jggStufe_reihenfolge (o v : Wertung) :
    (stufe o v = .strafausspruch ↔ o = .nein ∧ v = .nein) ∧ (o = .ja → stufe o v = .schuldspruchOhneStrafe) := by
  cases o <;> cases v <;> decide

/-! ## § 15: Nachträglicher Strafausspruch -/

/-- § 15 Abs 1 Satz 1: Muss die vorbehaltene Strafe ausgesprochen werden? Neuerliche Verurteilung wegen einer vor Ablauf der Probezeit begangenen Tat und zusätzlich geboten. Schon nachträglich ausgesprochen (RS0075175): nein.
    @key p15/abs1/satz1 -/
def strafausspruchPflicht15 (schonAusgesprochen neuerlichVerurteilt tatVorAblaufDerProbezeit : Bool) (zusaetzlichGeboten : Wertung) : Wertung :=
  if schonAusgesprochen || !(neuerlichVerurteilt && tatVorAblaufDerProbezeit) then .nein else zusaetzlichGeboten

/-- § 15 Abs 1 Satz 2: Darf die Strafe ausgesprochen werden? Weisung trotz förmlicher Mahnung aus bösem Willen nicht befolgt oder beharrliches Entziehen vom Bewährungshelfer; ab 1. Jänner 2016 nur, wenn nach den Umständen geboten.
    @key p15/abs1/satz2 -/
def strafausspruchZulaessigWeisung (entscheidung : Datum) (schonAusgesprochen : Bool) (weisungNichtBefolgt entziehtSichBeharrlich geboten : Wertung) : Wertung :=
  if schonAusgesprochen then .nein
  else
    let grund := Wertung.oder weisungNichtBefolgt entziehtSichBeharrlich
    if gilt .bgbl154_2015 entscheidung then Wertung.und grund geboten else grund

/-- § 15 Abs 2: Wird im Fall des Abs 1 keine Strafe ausgesprochen, sind verfügte Maßnahmen zu überprüfen.
    @key p15/abs2 -/
def massnahmenPruefen15 (neuerlichVerurteilt tatVorAblaufDerProbezeit strafeAusgesprochen : Bool) : Bool :=
  neuerlichVerurteilt && tatVorAblaufDerProbezeit && !strafeAusgesprochen

/-- Stand eines bei Ablauf der Probezeit anhängigen Strafverfahrens. -/
inductive Anhaengig where
  | keines
  | laeuftNoch
  | beendet (am : Datum)
  deriving DecidableEq, Repr

/-- § 15 Abs 3 Satz 1: Ende der Sechsmonatsfrist für den nachträglichen Strafausspruch, ab Ablauf der Probezeit oder ab Beendigung des bei Ablauf anhängigen Verfahrens; solange es läuft, läuft keine Frist (`none`). Ohne und mit Verschiebung nach § 84 Abs 1 Z 5 StPO.
    @key p15/abs3/satz1 -/
def strafausspruchFrist15 (k : Fristkalender) (probezeitEnde : Datum) : Anhaengig → Option Ende
  | .keines => some (endeMitOderOhneVerschiebung k (probezeitEnde.plusMonate 6).toTag)
  | .laeuftNoch => none
  | .beendet am => some (endeMitOderOhneVerschiebung k (am.plusMonate 6).toTag)

/-- § 15 Abs 3 Satz 1: Ist der Strafausspruch am `tag` noch rechtzeitig? Läuft das Verfahren noch, ja.
    @key p15/abs3/satz1 -/
def strafausspruchRechtzeitig (k : Fristkalender) (probezeitEnde : Datum) (v : Anhaengig) (tag : Datum) : Wertung :=
  match strafausspruchFrist15 k probezeitEnde v with
  | none => .ja
  | some e => e.rechtzeitig tag.toTag

/-- **Beispiel (§ 15 Abs 3):** Probezeit bis 10. März 2026: Frist bis 10. September 2026 (Donnerstag), am 11. nicht mehr; endet ein bei Ablauf anhängiges Verfahren am 2. Juni, läuft sie bis 2. Dezember 2026; solange es läuft, immer rechtzeitig. -/
theorem jggFrist15_beispiel :
    strafausspruchRechtzeitig kalender2026 ⟨2026, 3, 10⟩ .keines ⟨2026, 9, 10⟩ = .ja ∧
    strafausspruchRechtzeitig kalender2026 ⟨2026, 3, 10⟩ .keines ⟨2026, 9, 11⟩ = .nein ∧
    strafausspruchRechtzeitig kalender2026 ⟨2026, 3, 10⟩ (.beendet ⟨2026, 6, 2⟩) ⟨2026, 12, 2⟩ = .ja ∧
    strafausspruchRechtzeitig kalender2026 ⟨2026, 3, 10⟩ .laeuftNoch ⟨2027, 1, 1⟩ = .ja := by
  decide

/- @nicht-modelliert p15/abs3/satz2: Form der Entscheidung (Beschluss), wenn endgültig von der Strafe abgesehen wird. -/

/-! ## § 16: Verfahren -/

/-- Wer über den nachträglichen Strafausspruch entscheidet. -/
inductive Zustaendig16 where
  /-- Ohne Antrag der Staatsanwaltschaft gibt es keinen Ausspruch. -/
  | keinAusspruch
  /-- Das im neuen Verfahren erkennende Gericht (§ 494a StPO). -/
  | gerichtDerNeuerlichenVerurteilung
  /-- Sonst das Erstgericht, nach mündlicher Verhandlung durch Urteil. -/
  | erstgerichtNachVerhandlung
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Antrag der Staatsanwaltschaft und Zuständigkeit.
    @key p16/abs1/satz1, p16/abs1/satz2 -/
def zustaendig16 (antrag neuerlicheVerurteilung : Bool) : Zustaendig16 :=
  if !antrag then .keinAusspruch
  else if neuerlicheVerurteilung then .gerichtDerNeuerlichenVerurteilung else .erstgerichtNachVerhandlung

/- @nicht-modelliert p16/abs1/satz3: Beschränkung des Verhandlungsgegenstands auf die Strafe; Verfahrensvorgabe. -/
/- @nicht-modelliert p16/abs2: Verweis auf die Rechtsmittel gegen den Ausspruch der Strafe, keine eigene Regel. -/

/-! ## § 18: Vorzeitige Beendigung der Probezeit -/

/-- § 18 Satz 1: Darf das Gericht die Probezeit vorzeitig beenden und endgültig machen? Jugendstraftat (oder Tat vor dem 21. Geburtstag), mindestens ein Jahr abgelaufen, neue Tatsachen bekräftigen die Prognose. Gilt gleich nach Schuldspruch unter Vorbehalt, bedingter Nachsicht und bedingter Entlassung.
    @key p18/t1/satz1 -/
def beendigungZulaessig18 (alterBeiTat : Nat) (entscheidung : Datum) (abgelaufeneMonate : Nat) (neueTatsachenBekraeftigen : Wertung) : Option Wertung :=
  if !gilt .bgbl19_2001 entscheidung then none
  else some (if !persoenlich alterBeiTat entscheidung || decide (abgelaufeneMonate < 12) then .nein else neueTatsachenBekraeftigen)

/-- § 18 Satz 2: Vor dem Beschluss ist der Bewährungshelfer zu hören, wenn einer bestellt ist, auch wenn das Ergebnis noch offen ist.
    @key p18/t1/satz2 -/
def bewaehrungshelferHoeren18 (bewaehrungshelferBestellt : Bool) : Bool := bewaehrungshelferBestellt

/-- **Beispiele (§§ 12, 13, 18):** -/
theorem jggSchuldspruch_beispiele :
    schuldspruchOhneStrafe12 17 ⟨2024, 1, 1⟩ .ja .ja .nein = some .ja ∧
    schuldspruchOhneStrafe12 17 ⟨2024, 1, 1⟩ .ja .ja .ja = some .offen ∧
    schuldspruchOhneStrafe12 20 ⟨2015, 1, 1⟩ .ja .ja .nein = some .nein ∧
    schuldspruchOhneStrafe12 20 ⟨2016, 1, 1⟩ .ja .ja .nein = some .ja ∧
    vorbehalt13 17 ⟨2024, 1, 1⟩ .ja .nein = some .ja ∧
    beendigungZulaessig18 17 ⟨2024, 1, 1⟩ 11 .ja = some .nein ∧
    beendigungZulaessig18 17 ⟨2024, 1, 1⟩ 12 .ja = some .ja := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§§ 12, 13, 15 Abs 1):** -/
theorem jggNachtraeglich_tabelle :
    schuldspruchOhneStrafe12 17 ⟨2024, 1, 1⟩ .ja .nein .nein = some .nein ∧
    vorbehalt13 25 ⟨2024, 1, 1⟩ .ja .nein = some .nein ∧
    strafausspruchPflicht15 false true true .ja = .ja ∧ strafausspruchPflicht15 true true true .ja = .nein ∧
    strafausspruchPflicht15 false false true .ja = .nein ∧ strafausspruchPflicht15 false true false .ja = .nein ∧
    strafausspruchZulaessigWeisung ⟨2024, 1, 1⟩ false .ja .nein .ja = .ja ∧
    strafausspruchZulaessigWeisung ⟨2024, 1, 1⟩ false .nein .ja .ja = .ja ∧
    strafausspruchZulaessigWeisung ⟨2024, 1, 1⟩ false .ja .ja .nein = .nein ∧
    strafausspruchZulaessigWeisung ⟨2024, 1, 1⟩ false .nein .nein .ja = .nein ∧
    strafausspruchZulaessigWeisung ⟨2015, 12, 31⟩ false .ja .nein .nein = .ja ∧
    strafausspruchZulaessigWeisung ⟨2024, 1, 1⟩ true .ja .nein .ja = .nein := by
  decide

/-- **Sätze (§§ 15 Abs 2 und 3, 16, 18 Satz 2):** -/
theorem jggMassnahmen_tabelle :
    massnahmenPruefen15 true true false = true ∧ massnahmenPruefen15 true true true = false ∧
    massnahmenPruefen15 false true false = false ∧ massnahmenPruefen15 true false false = false ∧
    strafausspruchRechtzeitig kalender2026 ⟨2026, 3, 10⟩ (.beendet ⟨2026, 6, 2⟩) ⟨2026, 12, 3⟩ = .nein ∧
    zustaendig16 false true = .keinAusspruch ∧ zustaendig16 true true = .gerichtDerNeuerlichenVerurteilung ∧
    zustaendig16 true false = .erstgerichtNachVerhandlung ∧
    bewaehrungshelferHoeren18 true = true ∧ bewaehrungshelferHoeren18 false = false := by
  decide

end AustrianLawLean.JGG.Schuldspruch
