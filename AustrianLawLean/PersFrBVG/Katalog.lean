import AustrianLawLean.Grundlagen.Wertung

/-!
# Entzug der persönlichen Freiheit: der geschlossene Katalog (Art 1 und 2 PersFrBVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesverfassungsgesetz über den Schutz der persönlichen Freiheit
(PersFrBVG, BGBl. Nr. 684/1988, Gesetzesnummer 10000950; in der Rechtsprechung und im RIS auch „PersFrSchG 1988“): Art 1 (`NOR12012284`),
Art 2 (`NOR12012285`), Art 5 (`NOR12012289`), Art 8 (`NOR40093298`). Eine kundgemachte künftige Fassung gibt es nicht; die RIS-Änderungsabfrage der letzten 365 Tage zeigt keine Änderung des PersFrBVG. **Rang:** Bundesverfassungsgesetz (Verfassungsrang), in Kraft seit 1. Jänner 1991
(VfGH G155/91 nennt als Inkrafttreten den 1. Jänner 1991 nach Art 8 Abs 1; Abs 1, 2 und 4 des Art 8 sind im RIS als nicht mehr geltend
festgestellt, BGBl. I Nr. 2/2008). Das Verhältnis zur EMRK regelt Art 8 Abs 3 („Die Konvention zum Schutze der Menschenrechte und
Grundfreiheiten, BGBl. Nr. 210/1958, bleibt unberührt.“, `NOR40093298`): Beide gelten nebeneinander, der strengere Maßstab entscheidet
(`EMRK.Freiheit`).

Zitate:
* **Art 1 Abs 1 PersFrBVG:** „Jedermann hat das Recht auf Freiheit und Sicherheit (persönliche Freiheit).“
* **Art 1 Abs 2 PersFrBVG:** „Niemand darf aus anderen als den in diesem Bundesverfassungsgesetz genannten Gründen oder auf eine andere als die
  gesetzlich vorgeschriebene Weise festgenommen oder angehalten werden.“
* **Art 1 Abs 3 PersFrBVG:** „Der Entzug der persönlichen Freiheit darf nur gesetzlich vorgesehen werden, wenn dies nach dem Zweck der Maßnahme notwendig ist; die
  persönliche Freiheit darf jeweils nur entzogen werden, wenn und soweit dies nicht zum Zweck der Maßnahme außer Verhältnis steht.“
* **Art 2 Abs 1 PersFrBVG:** „Die persönliche Freiheit darf einem Menschen in folgenden Fällen auf die gesetzlich vorgeschriebene Weise entzogen werden: 1. wenn auf
  Grund einer mit Strafe bedrohten Handlung auf Freiheitsentzug erkannt worden ist; 2. wenn er einer bestimmten, mit gerichtlicher oder finanzbehördlicher Strafe
  bedrohten Handlung verdächtig ist, a) zum Zwecke der Beendigung des Angriffes oder zur sofortigen Feststellung des Sachverhalts, sofern der Verdacht im engen zeitlichen
  Zusammenhang mit der Tat oder dadurch entsteht, daß er einen bestimmten Gegenstand innehat, b) um ihn daran zu hindern, sich dem Verfahren zu entziehen oder Beweismittel
  zu beeinträchtigen, oder c) um ihn bei einer mit beträchtlicher Strafe bedrohten Handlung an der Begehung einer gleichartigen Handlung oder an der Ausführung zu hindern;
  3. zum Zweck seiner Vorführung vor die zuständige Behörde wegen des Verdachtes einer Verwaltungsübertretung, bei der er auf frischer Tat betreten wird, sofern die
  Festnahme zur Sicherung der Strafverfolgung oder zur Verhinderung weiteren gleichartigen strafbaren Handelns erforderlich ist; 4. um die Befolgung einer rechtmäßigen
  Gerichtsentscheidung oder die Erfüllung einer durch das Gesetz vorgeschriebenen Verpflichtung zu erzwingen; 5. wenn Grund zur Annahme besteht, daß er eine Gefahrenquelle
  für die Ausbreitung ansteckender Krankheiten sei oder wegen psychischer Erkrankung sich oder andere gefährde; 6. zum Zweck notwendiger Erziehungsmaßnahmen bei einem
  Minderjährigen; 7. wenn dies notwendig ist, um eine beabsichtigte Ausweisung oder Auslieferung zu sichern.“
* **Art 2 Abs 2 PersFrBVG:** „Niemand darf allein deshalb festgenommen oder angehalten werden, weil er nicht in der Lage ist, eine vertragliche Verpflichtung zu erfüllen.“
* **Art 5 Abs 2 Satz 1 PersFrBVG:** „Wenn gelindere Mittel ausreichen, ist vom Freiheitsentzug abzusehen.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "PersFrSchG 1988 Art1" --gericht Vfgh --text` und `"PersFrSchG 1988 Art2"` (jeweils die ersten Treffer gelesen, darunter G53/2022, G164/2020, G187/2023). Die Zitate sind im Volltext gelesen; `tools/zitate.py` meldet sie als nicht gefunden, weil es nur Normtexte durchsucht (bekannter Fehlalarm, AGENTS.md).
* **VfGH G53/2022** (ECLI:AT:VFGH:2022:G53.2022, 1. 12. 2022): „Damit verlangt das PersFrSchG für die Verhängung der Untersuchungshaft nach unbestrittener Auffassung im Einzelfall
  die Feststellung, dass einer der genannten Haftgründe vorliegt.“ Und: „Das PersFrSchG bindet den Entzug der persönlichen Freiheit als einen der gravierendsten Eingriffe in
  Grundrechte des Einzelnen an detaillierte Haftgründe und die Notwendigkeit eines auf einen spezifischen Haftgrund gestützten Freiheitsentzuges im Einzelfall.“ Das ist die
  Rechtsprechung dazu, dass die Zuordnung zu einem Grund des Katalogs und seine Voraussetzungen im Einzelfall festzustellen sind (Aufhebung der „bedingt obligatorischen“
  Untersuchungshaft, § 173 Abs 6 StPO, wegen Verstoßes gegen Art 1 Abs 3 und Art 2 Abs 1 Z 2). Im Modell die Stufen `EntzugsStufe.grund` und `EntzugsStufe.voraussetzungen`.
* **VfGH G187/2023** (ECLI:AT:VFGH:2023:G187.2023, 28. 9. 2023): Die „bedingt obligatorische Festnahme“ nach § 170 Abs 2 StPO verstößt nicht gegen das PersFrBVG; die
  Festnahme sei „gleichsam der erste Akt“, und die Voraussetzungen der Festnahme seien „aus verfassungsrechtlicher Sicht anders als die Voraussetzungen für die nachfolgende
  (möglicherweise länger dauernde) Anhaltung zu sehen“. Wichtig für die Schablone: Sie prüft Festnahme und Anhaltung mit denselben Stufen, die Rechtsprechung stellt an die
  Festnahme geringere Anforderungen an die Einzelfallprüfung; das rechnet das Modell nicht (siehe „Nicht modelliert“).
* **VfGH G164/2020 ua** (ECLI:AT:VFGH:2020:G164.2020, 7. 10. 2020): Art 1 Abs 3 „schließt auch das Gebot der Angemessenheit des Eingriffes im Sinne einer Verhältnismäßigkeit zwischen dem
  Zweck der freiheitsentziehenden Maßnahme und dem dadurch bewirkten Eingriff in das Schutzgut der persönlichen Freiheit mit ein“; auch ein „an sich erforderlicher, geeigneter und
  zunächst angemessener Freiheitsentzug“ könne „unverhältnismäßig werden, wenn er eine bestimmte – entweder gesetzlich fixierte oder nach den Umständen zu konkretisierende -
  Höchstdauer überschreitet“. Im Modell ist die Verhältnismäßigkeit eine Wertung, die der Aufrufer für den Zeitpunkt der Prüfung trifft; die Dauer rechnet das Modell nicht.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Alles, was eine Auslegung oder Abwägung verlangt, ist `Grundlagen.Wertung.Wertung` mit der Voreinstellung `offen`: die Voraussetzungen des gewählten Grundes (Verdacht, enger zeitlicher
Zusammenhang, Gefahr), die „beträchtliche Strafe“ (Z 2 lit c), die „gesetzlich vorgeschriebene Weise“, die Verhältnismäßigkeit (Art 1 Abs 3), das Reichen gelinderer Mittel
(Art 5 Abs 2 Satz 1) und das „allein deshalb“ des Art 2 Abs 2. Das Ergebnis hat dafür einen eigenen Offen-Ausgang (`EntzugsErgebnis.offen` mit der Stufe, an der es hängt). **`zulaessig`
heißt hier nur: Zuordnung zu einem Grund des Katalogs und alle in diesem Modul geprüften Stufen sind `ja`.** Es ist keine Aussage, dass die Festnahme oder Anhaltung insgesamt rechtmäßig
ist: Befehl, Fristen und Rechte stehen in `Festnahme`, der Rechtsweg in `Verfahren`, die EMRK in `EMRK.Freiheit`. Ein feststehender Mangel (`nein`) schlägt jede offene Wertung
(`mangel_geht_vor_offen`); die Zuordnung `keinGrund` (der Aufrufer stellt fest, dass kein Grund des Art 2 Abs 1 passt) ist nach Art 1 Abs 2 immer ein Mangel (`kein_grund_verboten`). Die
Zuordnung `offen` (der Aufrufer weiß nicht, welcher Grund passt) wird nie als „kein Grund“ gelesen. „Gelindere Mittel“ gilt nach der Stellung des Art 5 Abs 2 (unter dem Verdachtsgrund) nur
bei den Gründen der Z 2 (Lesart; für die übrigen Gründe ergibt sich dasselbe Gebot aus der Verhältnismäßigkeit nach Art 1 Abs 3).

## Befunde

* **Der Katalog ist geschlossen (`katalog_geschlossen`, `ziffern_eins_bis_sieben`):** Zehn Konstruktoren, jeder mit einer Ziffer von 1 bis 7 (Z 2 hat drei Buchstaben, Z 5 zwei Alternativen); es gibt keine
  Ziffer 8 und keinen Grund außerhalb. Ein Entzug, der unter keinen Grund fällt, ist nie zulässig (`kein_grund_verboten`), auch wenn alle übrigen Stufen offen oder erfüllt sind.
* **Ein Grund allein genügt nie (`grund_allein_nie_zulaessig`):** Wer nur den Grund nennt, bekommt `offen` (nicht „zulässig“): Voraussetzungen, Weise, Verhältnismäßigkeit und der Ausschluss der
  Schuldhaft müssen hinzukommen. `zulaessig_iff` zählt sie auf, und jeder der zehn Gründe kann mit allen Stufen `ja` zulässig werden (`alle_gruende_erreichen_zulaessig`).
* **Schuldhaft ist nie ein Grund (`vertragsschuld_verboten`):** Wird jemand allein deshalb festgenommen, weil er eine vertragliche Verpflichtung nicht erfüllen kann, ist das unzulässig, auch wenn
  der Aufrufer die Zwangsmaßnahme auf Z 4 („Erfüllung einer durch das Gesetz vorgeschriebenen Verpflichtung“) stützt.
* **Mangel vor Offen, Entscheidung bleibt (`mangel_geht_vor_offen`, `pruefe_bestimmt_bleibt`, `pruefe_entschieden_nie_offen`):** Ist das Ergebnis bei offenen Wertungen schon „zulässig“ oder „unzulässig“,
  bleibt es bei jeder Entscheidung der offenen Wertungen so (bei „unzulässig“ kann die Stufe wechseln); mit nur entschiedenen Wertungen gibt es nie `offen`.

## Nicht modelliert

* Die Gründe im Einzelnen: Was ein „Verdacht“ ist, ein enger zeitlicher Zusammenhang, „beträchtliche Strafe“ (nur als Wertung neben den Voraussetzungen des Grundes), Verwaltungsübertretung bei frischer Tat, die
  Gefährdung bei psychischer Erkrankung (`UbG/*`), der Minderjährige, die Sicherung der Ausweisung (`FPG/*`) sind Parameter, keine Rechnung. Anschlüsse: Z 1 mit `StPO/Haft`, Z 2 mit `StPO/Haft` und
  `StPO/Rechte`, Z 5 mit `UbG/Aufnahme`, `UbG/Voraussetzungen`, `HeimAufG/Freiheitsbeschraenkung`, Z 7 mit `FPG/Schubhaft`, `FPG/SchubhaftDauer`, `BFAVG/Schubhaftkontrolle`.
* Art 1 Abs 3 erster Halbsatz (der Gesetzgeber darf den Entzug nur vorsehen, wenn er notwendig ist): Das Modell prüft die Vollziehung im Einzelfall, nicht die Verfassungsmäßigkeit des Gesetzes
  (VfGH G53/2022, G164/2020, G187/2023 prüfen Gesetze).
* Der Unterschied in der Prüfungsdichte zwischen Festnahme und Anhaltung (VfGH G187/2023), die Gesamtdauer mehrerer Anhaltungen (VfGH G164/2020), Art 1 Abs 4 (Behandlung, siehe `Festnahme`).
* Der Ausdruck „Anhaltung“ (Freiheitsentziehung im Sinn der Rechtsprechung, Abgrenzung zur bloßen Beschränkung der Bewegungsfreiheit, vgl. OGH RS0122464 zu § 1 GRBG) ist Eingabe: Wer die Schablone anwendet, hat die Freiheitsentziehung schon festgestellt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PersFrBVG.Katalog

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gründe des Art 2 Abs 1 PersFrBVG, aufgelöst nach Ziffern, Buchstaben und Alternativen. Es sind sieben Ziffern (`Freiheitsgrund.ziffer`); Z 2 hat drei Buchstaben, Z 5 zwei Alternativen. -/
inductive Freiheitsgrund where
  /-- Art 2 Abs 1 Z 1: Auf Freiheitsentzug erkannt, „auf Grund einer mit Strafe bedrohten Handlung“. -/
  | strafurteil
  /-- Art 2 Abs 1 Z 2 lit a: Verdacht, zur Beendigung des Angriffes oder zur sofortigen Feststellung des Sachverhalts. -/
  | beendigungDesAngriffs
  /-- Art 2 Abs 1 Z 2 lit b: Verdacht, um ihn am Entziehen vom Verfahren oder am Beeinträchtigen von Beweismitteln zu hindern. -/
  | verfahrensentziehung
  /-- Art 2 Abs 1 Z 2 lit c: Verdacht, um ihn bei einer mit beträchtlicher Strafe bedrohten Handlung an einer gleichartigen Handlung oder an der Ausführung zu hindern. -/
  | tatverhinderung
  /-- Art 2 Abs 1 Z 3: Vorführung wegen einer Verwaltungsübertretung, bei der er auf frischer Tat betreten wird. -/
  | vorfuehrungWegenVerwaltungsuebertretung
  /-- Art 2 Abs 1 Z 4: Erzwingung der Befolgung einer rechtmäßigen Gerichtsentscheidung oder einer gesetzlichen Verpflichtung. -/
  | erzwingung
  /-- Art 2 Abs 1 Z 5, erste Alternative: Gefahrenquelle für die Ausbreitung ansteckender Krankheiten. -/
  | ansteckendeKrankheit
  /-- Art 2 Abs 1 Z 5, zweite Alternative: wegen psychischer Erkrankung Gefährdung seiner selbst oder anderer. -/
  | psychischeErkrankung
  /-- Art 2 Abs 1 Z 6: notwendige Erziehungsmaßnahmen bei einem Minderjährigen. -/
  | erziehungMinderjaehriger
  /-- Art 2 Abs 1 Z 7: Sicherung einer beabsichtigten Ausweisung oder Auslieferung. -/
  | ausweisungOderAuslieferung
  deriving DecidableEq, Repr

namespace Freiheitsgrund

/-- Die Ziffer des Art 2 Abs 1, unter der der Grund steht (1 bis 7). -/
def ziffer : Freiheitsgrund → Nat
  | strafurteil => 1
  | beendigungDesAngriffs => 2
  | verfahrensentziehung => 2
  | tatverhinderung => 2
  | vorfuehrungWegenVerwaltungsuebertretung => 3
  | erzwingung => 4
  | ansteckendeKrankheit => 5
  | psychischeErkrankung => 5
  | erziehungMinderjaehriger => 6
  | ausweisungOderAuslieferung => 7

/-- Gehört der Grund zur Ziffer 2 (Verdacht einer mit gerichtlicher oder finanzbehördlicher Strafe bedrohten Handlung)? Nur diese Gründe stehen unter Art 4 Abs 1 und 2 (Befehl) und Art 5 Abs 2 (gelindere Mittel). -/
def istZ2 (g : Freiheitsgrund) : Bool := g.ziffer == 2

/-- Alle Gründe des Katalogs. -/
def alle : List Freiheitsgrund :=
  [strafurteil, beendigungDesAngriffs, verfahrensentziehung, tatverhinderung, vorfuehrungWegenVerwaltungsuebertretung, erzwingung,
   ansteckendeKrankheit, psychischeErkrankung, erziehungMinderjaehriger, ausweisungOderAuslieferung]

end Freiheitsgrund

/-- **Satz (der Katalog ist geschlossen):** Jeder Grund steht in der Liste der zehn Gründe, und es gibt keinen anderen. -/
theorem katalog_geschlossen (g : Freiheitsgrund) : g ∈ Freiheitsgrund.alle := by
  cases g <;> simp [Freiheitsgrund.alle]

/-- **Satz (sieben Ziffern):** Die Ziffern aller Gründe liegen zwischen 1 und 7, und jede Ziffer von 1 bis 7 kommt vor: Es gibt keine Ziffer 8 und keine Lücke. -/
theorem ziffern_eins_bis_sieben :
    (∀ g : Freiheitsgrund, 1 ≤ g.ziffer ∧ g.ziffer ≤ 7) ∧
      (∀ n : Nat, 1 ≤ n → n ≤ 7 → ∃ g ∈ Freiheitsgrund.alle, g.ziffer = n) := by
  refine ⟨fun g => by cases g <;> simp [Freiheitsgrund.ziffer], fun n h1 h7 => ?_⟩
  have : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨.strafurteil, by simp [Freiheitsgrund.alle], rfl⟩
  · exact ⟨.beendigungDesAngriffs, by simp [Freiheitsgrund.alle], rfl⟩
  · exact ⟨.vorfuehrungWegenVerwaltungsuebertretung, by simp [Freiheitsgrund.alle], rfl⟩
  · exact ⟨.erzwingung, by simp [Freiheitsgrund.alle], rfl⟩
  · exact ⟨.ansteckendeKrankheit, by simp [Freiheitsgrund.alle], rfl⟩
  · exact ⟨.erziehungMinderjaehriger, by simp [Freiheitsgrund.alle], rfl⟩
  · exact ⟨.ausweisungOderAuslieferung, by simp [Freiheitsgrund.alle], rfl⟩

/-- Wozu der Aufrufer den Entzug einordnet: zu einem Grund des Katalogs, zu keinem (er hat geprüft, dass kein Grund des Art 2 Abs 1 passt: Art 1 Abs 2 verbietet den Entzug), oder noch nicht
    (`offen`, die Voreinstellung). `offen` wird nie wie `keinGrund` gelesen. -/
inductive Zuordnung where
  /-- Der Entzug fällt unter diesen Grund. -/
  | grund (g : Freiheitsgrund)
  /-- Kein Grund des Art 2 Abs 1 passt. -/
  | keinGrund
  /-- Noch nicht eingeordnet. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Lage eines Entzugs der persönlichen Freiheit (Festnahme oder Anhaltung). Jede Wertung hat die Voreinstellung `offen` (AGENTS.md 3.2); ein Aufrufer, der `ja` oder `nein` einsetzt,
    nennt die Annahme dort, wo der Leser das Ergebnis liest. Die Felder folgen dem Wortlaut (Art 5 Abs 2 Satz 1: „wenn gelindere Mittel ausreichen“; Art 2 Abs 2: „allein deshalb“). -/
structure Entzugslage where
  /-- Art 1 Abs 2, Art 2 Abs 1: Zu welchem Grund gehört der Entzug? -/
  zuordnung : Zuordnung := .offen
  /-- Art 2 Abs 1: Die besonderen Voraussetzungen des gewählten Grundes liegen vor (Verdacht, enger zeitlicher Zusammenhang, Gefahr, Notwendigkeit je nach Grund). -/
  voraussetzungen : Wertung := .offen
  /-- Art 2 Abs 1 Z 2 lit c: Die Handlung ist „mit beträchtlicher Strafe bedroht“ (nur bei `Freiheitsgrund.tatverhinderung`). -/
  beitraechtlicheStrafe : Wertung := .offen
  /-- Art 1 Abs 2, Art 2 Abs 1 Einleitung: Der Entzug geschieht „auf die gesetzlich vorgeschriebene Weise“ (gesetzliche Grundlage und Verfahren). -/
  gesetzlicheWeise : Wertung := .offen
  /-- Art 1 Abs 3 zweiter Halbsatz: Die Freiheit wird nur entzogen, „wenn und soweit dies nicht zum Zweck der Maßnahme außer Verhältnis steht“. -/
  verhaeltnismaessig : Wertung := .offen
  /-- Art 5 Abs 2 Satz 1: „Wenn gelindere Mittel ausreichen“; `ja` heißt: Sie reichen aus, der Freiheitsentzug ist zu unterlassen. -/
  gelindereMittelReichen : Wertung := .offen
  /-- Art 2 Abs 2: Die Person wird „allein deshalb“ festgenommen oder angehalten, weil sie eine vertragliche Verpflichtung nicht erfüllen kann; `ja` heißt: das Verbot greift. -/
  alleinWegenVertragsschuld : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Stufen der Prüfung, in der Reihenfolge, in der der erste feststehende Mangel gemeldet wird. -/
inductive EntzugsStufe where
  /-- Zuordnung zu einem Grund des Katalogs (Art 1 Abs 2, Art 2 Abs 1). -/
  | grund
  /-- Der Entzug erfolgt nicht allein wegen einer nicht erfüllbaren vertraglichen Verpflichtung (Art 2 Abs 2). -/
  | vertragsschuld
  /-- Die Voraussetzungen des Grundes (einschließlich der beträchtlichen Strafe bei Z 2 lit c). -/
  | voraussetzungen
  /-- „Auf die gesetzlich vorgeschriebene Weise“. -/
  | gesetzlicheWeise
  /-- Verhältnismäßigkeit (Art 1 Abs 3). -/
  | verhaeltnismaessigkeit
  /-- Gelindere Mittel (Art 5 Abs 2 Satz 1; nur Z 2). -/
  | gelindereMittel
  deriving DecidableEq, Repr

namespace EntzugsStufe

/-- Alle Stufen in der Reihenfolge der Prüfung. -/
def alle : List EntzugsStufe :=
  [grund, vertragsschuld, voraussetzungen, gesetzlicheWeise, verhaeltnismaessigkeit, gelindereMittel]

end EntzugsStufe

/-- Der Wert einer Stufe in der Lage: `ja` erfüllt, `nein` feststehender Mangel, `offen` nicht entschieden. Die Stufen `voraussetzungen` und `gelindereMittel` hängen vom Grund ab: ohne Grund (`offen`) sind sie `offen`,
    bei `keinGrund` ebenfalls `offen` (der Mangel liegt schon bei der Stufe `grund`). Die Voraussetzungen der Z 2 lit c verlangen zusätzlich die beträchtliche Strafe (Kleene-„und“). Die gelinderen Mittel gelten nur bei Z 2;
    bei den anderen Gründen ist die Stufe `ja`. -/
def stufenWert (l : Entzugslage) : EntzugsStufe → Wertung
  | .grund => match l.zuordnung with
    | .grund _ => .ja
    | .keinGrund => .nein
    | .offen => .offen
  | .vertragsschuld => Wertung.nicht l.alleinWegenVertragsschuld
  | .voraussetzungen => match l.zuordnung with
    | .grund .tatverhinderung => Wertung.und l.voraussetzungen l.beitraechtlicheStrafe
    | .grund _ => l.voraussetzungen
    | _ => .offen
  | .gesetzlicheWeise => l.gesetzlicheWeise
  | .verhaeltnismaessigkeit => l.verhaeltnismaessig
  | .gelindereMittel => match l.zuordnung with
    | .grund g => if g.istZ2 then Wertung.nicht l.gelindereMittelReichen else .ja
    | _ => .offen

/-- Der feststehende Mangel: die erste Stufe mit `nein`. Ein offener Wert davor ändert daran nichts. -/
def mangel? (l : Entzugslage) : Option EntzugsStufe :=
  EntzugsStufe.alle.find? (fun s => stufenWert l s == .nein)

/-- Die erste Stufe mit `offen`. -/
def erstOffen (l : Entzugslage) : Option EntzugsStufe :=
  EntzugsStufe.alle.find? (fun s => stufenWert l s == .offen)

/-- Ergebnis der Prüfung des Entzugs. `offen` ist weder „zulässig“ noch „unzulässig“. `zulaessig` heißt nur: Grund des Katalogs und alle Stufen dieses Moduls erfüllt (siehe Kopf). -/
inductive EntzugsErgebnis where
  /-- Grund des Katalogs, und alle Stufen sind `ja`. -/
  | zulaessig
  /-- Feststehender Mangel an dieser Stufe (die erste mit `nein`). -/
  | unzulaessig (stufe : EntzugsStufe)
  /-- Nicht entschieden: Die genannte Stufe (die erste offene) hängt an einer Wertung. -/
  | offen (stufe : EntzugsStufe)
  deriving DecidableEq, Repr

/-- Art 1 Abs 2 und 3, Art 2 Abs 1 und 2, Art 5 Abs 2 Satz 1 PersFrBVG: Ein feststehender Mangel (`nein`) ergibt `unzulaessig` (auch wenn eine andere Stufe offen ist); ohne Mangel ist das Ergebnis `zulaessig`, wenn alle
    Stufen `ja` sind, und sonst `offen` an der ersten offenen Stufe. -/
def pruefeEntzug (l : Entzugslage) : EntzugsErgebnis :=
  match mangel? l with
  | some s => .unzulaessig s
  | none => match erstOffen l with
    | some s => .offen s
    | none => .zulaessig

/-- Hilfssatz: Es gibt keinen Mangel genau dann, wenn keine Stufe `nein` ist. -/
theorem mangel_none_iff (l : Entzugslage) :
    mangel? l = none ↔ ∀ s ∈ EntzugsStufe.alle, stufenWert l s ≠ .nein := by
  unfold mangel?
  rw [List.find?_eq_none]
  simp

/-- Hilfssatz: Es gibt keine offene Stufe genau dann, wenn keine Stufe `offen` ist. -/
theorem erstOffen_none_iff (l : Entzugslage) :
    erstOffen l = none ↔ ∀ s ∈ EntzugsStufe.alle, stufenWert l s ≠ .offen := by
  unfold erstOffen
  rw [List.find?_eq_none]
  simp

/-- Hilfssatz: Ein gemeldeter Mangel ist wirklich ein `nein`. -/
theorem mangel_some (l : Entzugslage) {s : EntzugsStufe} (h : mangel? l = some s) : stufenWert l s = .nein := by
  have := List.find?_some h
  simpa using this

/-- Hilfssatz: Gibt es eine Stufe mit `nein`, gibt es einen gemeldeten Mangel. -/
theorem mangel_isSome (l : Entzugslage) (s : EntzugsStufe) (h : stufenWert l s = .nein) : ∃ s', mangel? l = some s' := by
  cases hm : mangel? l with
  | some s' => exact ⟨s', rfl⟩
  | none =>
    have := (mangel_none_iff l).1 hm s (by cases s <;> simp [EntzugsStufe.alle])
    exact absurd h this

/-- **Satz (zulässig genau dann, wenn alle Stufen `ja` sind):** `zulaessig` heißt: jede Stufe (Grund, Ausschluss der Schuldhaft, Voraussetzungen, Weise, Verhältnismäßigkeit, gelindere Mittel) ist `ja`. Ein `offen`
    genügt nie. -/
theorem zulaessig_iff (l : Entzugslage) : pruefeEntzug l = .zulaessig ↔ ∀ s ∈ EntzugsStufe.alle, stufenWert l s = .ja := by
  unfold pruefeEntzug
  constructor
  · intro h s hs
    cases hm : mangel? l with
    | some s' => simp [hm] at h
    | none =>
      cases ho : erstOffen l with
      | some s' => simp [hm, ho] at h
      | none =>
        have h1 := (mangel_none_iff l).1 hm s hs
        have h2 := (erstOffen_none_iff l).1 ho s hs
        cases hw : stufenWert l s <;> simp_all
  · intro h
    have hm : mangel? l = none := (mangel_none_iff l).2 (fun s hs => by simp [h s hs])
    have ho : erstOffen l = none := (erstOffen_none_iff l).2 (fun s hs => by simp [h s hs])
    simp [hm, ho]

/-- **Satz (zulässig hat einen Grund):** Ist der Entzug zulässig, hat der Aufrufer ihn einem Grund des Katalogs zugeordnet. Es gibt kein „zulässig“ ohne Grund. -/
theorem zulaessig_hat_grund (l : Entzugslage) (h : pruefeEntzug l = .zulaessig) : ∃ g, l.zuordnung = .grund g := by
  have := (zulaessig_iff l).1 h .grund (by simp [EntzugsStufe.alle])
  cases hz : l.zuordnung with
  | grund g => exact ⟨g, rfl⟩
  | keinGrund => simp [stufenWert, hz] at this
  | offen => simp [stufenWert, hz] at this

/-- **Satz (kein Grund, nie zulässig; Art 1 Abs 2):** Fällt der Entzug unter keinen Grund des Art 2 Abs 1, ist er unzulässig, gleich wie die übrigen Wertungen ausfallen (auch wenn alle `ja` sind). -/
theorem kein_grund_verboten (l : Entzugslage) (h : l.zuordnung = .keinGrund) : pruefeEntzug l = .unzulaessig .grund := by
  have : mangel? l = some .grund := by
    unfold mangel?
    simp [EntzugsStufe.alle, stufenWert, h]
  simp [pruefeEntzug, this]

/-- **Satz (ein feststehender Mangel schlägt Offen):** Ist auch nur eine Stufe `nein`, ist der Entzug unzulässig, gleich wie die offenen Stufen ausfallen. Die offenen Wertungen müssen dann nicht entschieden werden. -/
theorem mangel_geht_vor_offen (l : Entzugslage) (s : EntzugsStufe) (h : stufenWert l s = .nein) :
    ∃ s', pruefeEntzug l = .unzulaessig s' := by
  obtain ⟨s', hs'⟩ := mangel_isSome l s h
  exact ⟨s', by simp [pruefeEntzug, hs']⟩

/-- **Satz (ein Grund allein genügt nie):** Wer einen Entzug nur einem Grund zuordnet und sonst nichts entscheidet, bekommt `offen` (an der Stufe des Art 2 Abs 2), nie `zulaessig`. -/
theorem grund_allein_nie_zulaessig (g : Freiheitsgrund) :
    pruefeEntzug { zuordnung := .grund g } = .offen .vertragsschuld := by
  cases g <;> decide

/-- **Satz (Schuldhaft ist verboten; Art 2 Abs 2):** Wird jemand allein deshalb festgenommen oder angehalten, weil er eine vertragliche Verpflichtung nicht erfüllen kann, ist der Entzug unzulässig, gleich unter welchen Grund
    der Aufrufer ihn einordnet (auch Z 4) und gleich wie die übrigen Wertungen ausfallen. -/
theorem vertragsschuld_verboten (l : Entzugslage) (h : l.alleinWegenVertragsschuld = .ja) (hz : l.zuordnung ≠ .keinGrund) :
    pruefeEntzug l = .unzulaessig .vertragsschuld := by
  have : mangel? l = some .vertragsschuld := by
    unfold mangel?
    cases hzz : l.zuordnung <;> simp_all [EntzugsStufe.alle, stufenWert, Wertung.nicht]
  simp [pruefeEntzug, this]

/-! ## Verfeinerung: Eine getroffene Entscheidung kippt nicht -/

/-- `z'` verfeinert `z`: dieselbe Zuordnung, oder `z` war noch `offen`. -/
def Zuordnung.Verfeinert (z z' : Zuordnung) : Prop := z = .offen ∨ z = z'

/-- `l'` verfeinert `l`: jede Wertung und die Zuordnung von `l` ist in `l'` entweder geblieben oder, wenn sie offen war, entschieden (`Wertung.Verfeinert`). -/
def Entzugslage.Verfeinert (l l' : Entzugslage) : Prop :=
  Zuordnung.Verfeinert l.zuordnung l'.zuordnung ∧ Wertung.Verfeinert l.voraussetzungen l'.voraussetzungen ∧
    Wertung.Verfeinert l.beitraechtlicheStrafe l'.beitraechtlicheStrafe ∧ Wertung.Verfeinert l.gesetzlicheWeise l'.gesetzlicheWeise ∧
    Wertung.Verfeinert l.verhaeltnismaessig l'.verhaeltnismaessig ∧ Wertung.Verfeinert l.gelindereMittelReichen l'.gelindereMittelReichen ∧
    Wertung.Verfeinert l.alleinWegenVertragsschuld l'.alleinWegenVertragsschuld

/-- Hilfssatz: Jede Stufe verfeinert sich mit der Lage (Entscheiden macht nie etwas unbestimmter). -/
theorem stufenWert_mono {l l' : Entzugslage} (h : l.Verfeinert l') (s : EntzugsStufe) :
    Wertung.Verfeinert (stufenWert l s) (stufenWert l' s) := by
  obtain ⟨hz, h1, h2, h3, h4, h5, h6⟩ := h
  have hoff : ∀ x, Wertung.Verfeinert Wertung.offen x := fun x => Or.inl rfl
  have hrefl : ∀ x, Wertung.Verfeinert x x := fun x => Or.inr rfl
  rcases hz with hz | hz
  · cases s
    · simp only [stufenWert, hz]; exact hoff _
    · exact Wertung.nicht_mono h6
    · simp only [stufenWert, hz]; exact hoff _
    · exact h3
    · exact h4
    · simp only [stufenWert, hz]; exact hoff _
  · cases s
    · simp only [stufenWert, ← hz]
      cases l.zuordnung <;> exact hrefl _
    · exact Wertung.nicht_mono h6
    · simp only [stufenWert, ← hz]
      cases hzz : l.zuordnung with
      | grund g => cases g <;> first | exact h1 | exact Wertung.und_mono h1 h2
      | keinGrund => exact hoff _
      | offen => exact hoff _
    · exact h3
    · exact h4
    · simp only [stufenWert, ← hz]
      cases hzz : l.zuordnung with
      | grund g => cases g <;> first | exact hrefl _ | exact Wertung.nicht_mono h5
      | keinGrund => exact hoff _
      | offen => exact hoff _

/-- Hilfssatz: Ein feststehendes `nein` bleibt `nein`, wenn die Lage verfeinert wird. -/
theorem stufenWert_nein_bleibt {l l' : Entzugslage} (h : l.Verfeinert l') {s : EntzugsStufe}
    (hn : stufenWert l s = .nein) : stufenWert l' s = .nein := by
  have := stufenWert_mono h s
  rcases this with h0 | h0
  · rw [hn] at h0; cases h0
  · rw [← h0, hn]

/-- **Satz (eine Entscheidung kippt nicht):** Ist der Entzug bei offenen Wertungen schon `zulaessig`, bleibt er es, wenn weitere Wertungen entschieden werden. Ist er `unzulaessig`, bleibt er es (die Stufe, an der der erste
    Mangel liegt, kann wechseln, wenn die Entscheidung einen früheren Mangel aufdeckt). Nur `offen` ist vorläufig. -/
theorem pruefe_bestimmt_bleibt {l l' : Entzugslage} (h : l.Verfeinert l') :
    (pruefeEntzug l = .zulaessig → pruefeEntzug l' = .zulaessig) ∧
      (∀ s, pruefeEntzug l = .unzulaessig s → ∃ s', pruefeEntzug l' = .unzulaessig s') := by
  constructor
  · intro hz
    rw [zulaessig_iff] at hz ⊢
    intro s hs
    have := stufenWert_mono h s
    rw [hz s hs] at this
    rcases this with h0 | h0
    · cases h0
    · exact h0.symm
  · intro s hs
    have hm : mangel? l = some s := by
      unfold pruefeEntzug at hs
      cases hm : mangel? l with
      | some s' => simp [hm] at hs; rw [hs]
      | none =>
        cases ho : erstOffen l <;> simp [hm, ho] at hs
    exact mangel_geht_vor_offen l' s (stufenWert_nein_bleibt h (mangel_some l hm))

/-- Alle Wertungen und die Zuordnung sind entschieden (keine ist `offen`). -/
def Entzugslage.Entschieden (l : Entzugslage) : Prop :=
  l.zuordnung ≠ .offen ∧ l.voraussetzungen ≠ .offen ∧ l.beitraechtlicheStrafe ≠ .offen ∧ l.gesetzlicheWeise ≠ .offen ∧
    l.verhaeltnismaessig ≠ .offen ∧ l.gelindereMittelReichen ≠ .offen ∧ l.alleinWegenVertragsschuld ≠ .offen

/-- Hilfssatz: Bei entschiedener Lage mit einem Grund des Katalogs ist keine Stufe `offen` (bei `keinGrund` sind die abhängigen Stufen `offen`, der Mangel liegt aber schon bei der Stufe `grund`). -/
theorem stufenWert_ne_offen {l : Entzugslage} (h : l.Entschieden) (hk : l.zuordnung ≠ .keinGrund) (s : EntzugsStufe) :
    stufenWert l s ≠ .offen := by
  obtain ⟨hz, h1, h2, h3, h4, h5, h6⟩ := h
  cases s
  · cases hzz : l.zuordnung <;> simp_all [stufenWert]
  · cases hh : l.alleinWegenVertragsschuld <;> simp_all [stufenWert, Wertung.nicht]
  · cases hzz : l.zuordnung with
    | grund g =>
      cases g <;> simp only [stufenWert, hzz] <;> first
        | exact h1
        | (cases hv : l.voraussetzungen <;> cases hb : l.beitraechtlicheStrafe <;> simp_all [Wertung.und])
    | keinGrund => exact absurd hzz hk
    | offen => exact absurd hzz hz
  · exact h3
  · exact h4
  · cases hzz : l.zuordnung with
    | grund g =>
      cases g <;> simp only [stufenWert, hzz] <;> first
        | (simp [Freiheitsgrund.istZ2, Freiheitsgrund.ziffer]; done)
        | (simp [Freiheitsgrund.istZ2, Freiheitsgrund.ziffer]; cases hh : l.gelindereMittelReichen <;> simp_all [Wertung.nicht])
    | keinGrund => exact absurd hzz hk
    | offen => exact absurd hzz hz

/-- **Satz (entschieden, nie offen):** Sind Zuordnung und alle Wertungen entschieden, ist das Ergebnis `zulaessig` oder `unzulaessig`, nie `offen`. -/
theorem pruefe_entschieden_nie_offen {l : Entzugslage} (h : l.Entschieden) (s : EntzugsStufe) :
    pruefeEntzug l ≠ .offen s := by
  intro hs
  by_cases hk : l.zuordnung = .keinGrund
  · rw [kein_grund_verboten l hk] at hs
    cases hs
  · unfold pruefeEntzug at hs
    cases hm : mangel? l with
    | some s' => simp [hm] at hs
    | none =>
      cases ho : erstOffen l with
      | some s' =>
        have : stufenWert l s' = .offen := by
          have := List.find?_some ho
          simpa [erstOffen] using this
        exact stufenWert_ne_offen h hk s' this
      | none => simp [hm, ho] at hs

/-- **Satz (jeder Grund kann erreicht werden):** Zu jedem der zehn Gründe gibt es eine Lage, in der der Entzug `zulaessig` ist: Der Katalog ist nicht leer und keine Ziffer ist unerfüllbar. -/
theorem alle_gruende_erreichen_zulaessig (g : Freiheitsgrund) :
    pruefeEntzug { zuordnung := .grund g, voraussetzungen := .ja, beitraechtlicheStrafe := .ja, gesetzlicheWeise := .ja,
                   verhaeltnismaessig := .ja, gelindereMittelReichen := .nein, alleinWegenVertragsschuld := .nein } = .zulaessig := by
  cases g <;> decide

/-! ## Beispiele -/

/-- Beispiel: Kein Grund passt: unzulässig, auch wenn alles andere erfüllt ist. -/
example : pruefeEntzug { zuordnung := .keinGrund, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                         gelindereMittelReichen := .nein, alleinWegenVertragsschuld := .nein } = .unzulaessig .grund := by decide

/-- Beispiel: Z 4 mit Schuldhaft: unzulässig an der Stufe des Art 2 Abs 2. -/
example : pruefeEntzug { zuordnung := .grund .erzwingung, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                         alleinWegenVertragsschuld := .ja } = .unzulaessig .vertragsschuld := by decide

/-- Beispiel: Z 2 lit c ohne Entscheidung über die beträchtliche Strafe: offen an den Voraussetzungen. -/
example : pruefeEntzug { zuordnung := .grund .tatverhinderung, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                         gelindereMittelReichen := .nein, alleinWegenVertragsschuld := .nein } = .offen .voraussetzungen := by decide

/-- Beispiel: Gelindere Mittel reichen bei Z 2 lit b: unzulässig an dieser Stufe, auch wenn der Rest ausreicht. -/
example : pruefeEntzug { zuordnung := .grund .verfahrensentziehung, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                         gelindereMittelReichen := .ja, alleinWegenVertragsschuld := .nein } = .unzulaessig .gelindereMittel := by decide

/-- Beispiel: Gelindere Mittel gelten nicht bei Z 1 (Urteil): dort ist die Stufe `ja`, auch wenn der Aufrufer `ja` einsetzt. -/
example : pruefeEntzug { zuordnung := .grund .strafurteil, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                         gelindereMittelReichen := .ja, alleinWegenVertragsschuld := .nein } = .zulaessig := by decide

/-- Beispiel: Ein feststehender Mangel schlägt Offen: Verhältnismäßigkeit `nein`, alles andere offen. -/
example : pruefeEntzug { zuordnung := .grund .strafurteil, verhaeltnismaessig := .nein } = .unzulaessig .verhaeltnismaessigkeit := by decide

end AustrianLawLean.PersFrBVG.Katalog
