import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Jagdgesetz 1993: Jahresjagdkarte, Verweigerung und Jagdgastkarte (§§ 41, 42, 43, 44, 48)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 14. Dezember 2026 (Abruf über `ris.py`). Dokumentnummern:
§ 41 (`LSB40015761`), § 42 (`LSB40016910`), § 43 (`LSB40016911`), § 44 (`LSB40030149`), § 48 (`LSB40004069`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 41 Abs 2:** „Jagdkarten werden ausgestellt: a) als Jahresjagdkarten mit Geltung für ein Jagdjahr, unabhängig vom
  Zeitpunkt ihrer Ausstellung; b) als Jagdgastkarten mit Geltung für einen bestimmten Kalendertag zur Teilnahme an
  Niederwildtreibjagden oder für die Dauer von zwei Wochen.“
* **§ 42 Abs 2:** „Der Landesjägermeister darf die Jahresjagdkarte nur ausstellen, wenn 1. der Bewerber das 16. Lebensjahr
  vollendet hat und die jagdliche Eignung besitzt, 2. kein Verweigerungsgrund nach § 44 vorliegt, 3. eine allenfalls
  erforderliche Ausnahmebewilligung gemäß § 11 Abs 2 Waffengesetz vorliegt und 4. der Erlag des Jahresbeitrages an die
  Salzburger Jägerschaft (§ 124 Abs 3) nachgewiesen wird.“
* **§ 42 Abs 4:** „Vor Vollendung des 18. Lebensjahres dürfen die Besitzer von Jahresjagdkarten die Jagd nur in Begleitung
  eines volljährigen Jagdausübungsberechtigten, der im Besitz einer gültigen Jagdkarte ist, ausüben.“
* **§ 43 Abs 1:** „Bei der erstmaligen Bewerbung um eine Jahresjagdkarte hat der Bewerber den Nachweis der jagdlichen
  Eignung durch das Zeugnis über die erfolgreiche Ablegung der Jagdprüfung (§§ 49 ff.) zu erbringen.“ (Abs 2 bis 4 mit
  Ersatzprüfungen sind nicht modelliert.)
* **§ 44 Abs 1 Z 1:** Verweigerung bei „gerichtlich verurteilt“ wegen einer vorsätzlichen, mit mindestens einjähriger
  Freiheitsstrafe bedrohten Handlung oder wegen § 137 StGB, „wenn die Strafe nicht getilgt ist“.
* **§ 44 Abs 1 Z 2:** „bei welchen Tatsachen vorliegen, die die Annahme rechtfertigen, daß sie durch Verwendung von
  Jagdwaffen oder auf andere Weise die öffentliche Sicherheit gefährden werden“.
* **§ 44 Abs 1 Z 5:** verweigert „die auf Grund eines Erkenntnisses des Ehrengerichtes der Salzburger Jägerschaft aus dieser
  ausgeschlossen wurden oder gegen die in einem anderen Bundesland eine gleichartige Maßnahme verhängt wurde, auf die
  Dauer des Ausschlusses.“
* **§ 44 Abs 1 Z 3:** „[…] auf die Dauer von drei Jahren ab Rechtskraft der (letzten) Bestrafung“ (wegen Übertretung
  jagdrechtlicher, naturschutz- oder tierschutzrechtlicher Vorschriften, bei Verstoß gegen die Weidgerechtigkeit oder
  wiederholt). Z 3a (Nachtzielhilfen, fünf Jahre) ist in derselben Eingabe mitgemeint.
* **§ 44 Abs 1 Z 4:** „die nach ihrem sonstigen bisherigen Verhalten keine Gewähr für eine den gesetzlichen Vorschriften
  entsprechende Ausübung der Jagd bieten, auf die Dauer von fünf Jahren nach Beendung des vorgehaltenen Verhaltens“.
* **§ 48 Abs 1:** „Jagdgastkarten können vom Jagdinhaber mit Geltung für seine Jagdgebiete nur an Personen ausgestellt
  werden, die das 18. Lebensjahr bereits vollendet haben, wenn es sich nicht um Lehrlinge eines anerkannten
  Jagdbetriebes oder Schüler von Försterschulen handelt.“
* **§ 48 Abs 3 Satz 1:** „Jagdgastkarten dürfen längstens zwei Wochen vor dem Beginn ihrer Geltung und unter der
  Voraussetzung, daß kein Verweigerungsgrund gemäß § 44 vorliegt, nur an Personen ausgestellt werden, die eine gültige
  Jahresjagdkarte eines österreichischen Bundeslandes besitzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine. Abgefragt wurde nichts; Landesrecht zu Jagdkarten ist im VfGH-Bestand über `ris.py judikatur "Jagdgesetz"
--gericht Vfgh` ohne Treffer (Stand 14. 12. 2026).

## Befunde

* **Unter 16 keine Jahresjagdkarte (`unter_sechzehn_nein`):** Auch mit Prüfung, Beitrag und ohne jeden
  Verweigerungsgrund scheidet eine Karte vor Vollendung des 16. Lebensjahres aus; mit 16 ist die Altersgrenze erfüllt
  (`grenze_sechzehn`).
* **Feststehender Verweigerungsgrund schlägt offene Wertung (`feststehend_verurteilt_nein`):** Liegt eine Verurteilung
  nach Z 1 fest, ist die Karte `nein`, für jede Wertung der Z 2 und Z 4 (`feststehend_schlaegt_offen` als Beispiel).
  Die Wertung der Z 2 und Z 4 bleibt dann ohne Einfluss.
* **Ehrengericht schließt aus (`ehrengericht_nein`):** Ein Ausschluss aus der Jägerschaft nach Z 5 verweigert die Karte
  für die Dauer des Ausschlusses, unabhängig von allen Wertungen.
* **Offene Gefahrenprognose bleibt offen (`offen_bei_offener_gefahr`):** Entscheidet niemand die Gefahr nach Z 2,
  bleibt auch die Karte offen; das Modell nimmt keine Gefahr an.
* **Gastkarte erst mit 18 außer für Lehrlinge und Försterschüler (`gast_17_nein`, `gast_18_ja`,
  `gast_lehrling_17_ja`):** Die Altersgrenze des § 48 Abs 1 ist höher als die der Jahresjagdkarte (16). Die
  Ausnahme betrifft nur das Alter, nicht die Voraussetzung der österreichischen Jahresjagdkarte.
* **Zwei Geltungsarten (`geltung_tage`):** Eine Jagdgastkarte gilt einen Kalendertag oder zwei Wochen, also höchstens
  14 Tage; das Modell kennt keine dritte Dauer.

**Annahmen:** Die Tatsachen (Alter, Eignung, Beitrag, Strafregister, Gastkarte) sind Eingaben, also Pflichtfelder ohne
Voreinstellung. Die Wertungen nach § 44 Abs 1 Z 2 und Z 4 sind als `Wertung` vorgegeben (`ja`, `nein` oder `offen`).
Z 3 (Bestrafung innerhalb von drei oder fünf Jahren, Weidgerechtigkeit) ist eine Tatsache, deren Zeitraum der Aufrufer
prüft; das Modell rechnet den Zeitraum nicht selbst nach.

## Nicht modelliert

* § 42 Abs 3 (Übersetzung der Nachweise), § 43 Abs 2 bis 5 (Ersatzprüfungen, Eignungsprüfungen anderer Länder), § 45
  (Verlängerung), § 46 bis § 46b (Entziehung, Verfahren).
* § 48 Abs 1 ab Satz 2 (Geltung im Jagdjahr, Weiterverwendung von Gastkarten), § 48 Abs 2 (Unkostenbeitrag, Haftpflicht),
  Abs 4 bis 6. Die Vorlaufzeit „längstens zwei Wochen vor dem Beginn ihrer Geltung“ nach § 48 Abs 3 Satz 1 ist nicht
  modelliert; das Modell kennt keinen Ausstellungszeitpunkt.
* § 44 Abs 1 Z 1: die Ausnahme, wenn die Verurteilung der beschränkten Auskunft aus dem Strafregister unterliegt. Der
  Aufrufer gibt `vorsaetzlichVerurteilt` nur ein, wenn die Verurteilung zählt.
* **Ungeklärt:** § 48 Abs 3 Satz 2 nennt „ausländische Jagdgäste“, die ihre Eignung auch durch andere Jagdkarten
  nachweisen können. Der Satz 1 verlangt aber dieselbe Gastkarte nur bei einer österreichischen Jahresjagdkarte. Das
  Modell nimmt Satz 1 wörtlich und kennt keinen Sonderweg für Ausländer; die Lesart ist offen.
* Waffenrecht (§ 11 Waffengesetz 1996) als eigene Norm: nur die Tatsache der Ausnahmebewilligung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Tatsachen über den Bewerber um eine Jahresjagdkarte. Jedes Feld ist Pflicht (keine Voreinstellung). -/
structure Bewerber where
  /-- Vollendete Lebensjahre (§ 42 Abs 2 Z 1, § 42 Abs 4). -/
  lebensjahre : Nat
  /-- Jagdliche Eignung durch das Zeugnis der Jagdprüfung oder einen Ersatz nachgewiesen (§ 42 Abs 2 Z 1, § 43 Abs 1). -/
  eignung : Bool
  /-- Eine Ausnahmebewilligung nach § 11 Abs 2 Waffengesetz ist erforderlich (§ 42 Abs 2 Z 3). -/
  waffenAusnahmeNoetig : Bool
  /-- Die Ausnahmebewilligung liegt vor (§ 42 Abs 2 Z 3); ohne Bedarf ohne Belang. -/
  waffenAusnahmeVorhanden : Bool
  /-- Der Jahresbeitrag an die Salzburger Jägerschaft ist nachgewiesen (§ 42 Abs 2 Z 4). -/
  beitragNachgewiesen : Bool
  /-- Vorsätzlich verurteilt, Strafe nicht getilgt (§ 44 Abs 1 Z 1); nur einzutragen, wenn die Verurteilung nicht der
      beschränkten Auskunft aus dem Strafregister unterliegt. -/
  vorsaetzlichVerurteilt : Bool
  /-- Ausgeschlossen durch Erkenntnis des Ehrengerichtes der Salzburger Jägerschaft oder gleichartige Maßnahme in einem
      anderen Bundesland, für die Dauer des Ausschlusses (§ 44 Abs 1 Z 5). -/
  ehrengerichtAusschluss : Bool
  /-- Bestraft wegen einer Jagd-, Naturschutz- oder Tierschutzübertretung innerhalb der Frist des § 44 Abs 1 Z 3 oder 3a. -/
  jagdUebertretungSperre : Bool
  /-- Gefahr für die öffentliche Sicherheit (§ 44 Abs 1 Z 2): eine Wertung, weil die „Annahme“ gerechtfertigt sein muss. -/
  gefahr : Wertung
  /-- Keine Gewähr für gesetzmäßige Jagdausübung (§ 44 Abs 1 Z 4): eine Wertung. -/
  keineGewaehr : Wertung
  deriving Repr

/-- § 44 Abs 1: Verweigerungsgrund. Die feststehenden Tatsachen (Z 1, Z 3) gehen vor, die Wertungen (Z 2, Z 4) bleiben offen,
    wenn sie niemand entscheidet. -/
def verweigerung (b : Bewerber) : Wertung :=
  oder (ofBool (b.vorsaetzlichVerurteilt || b.jagdUebertretungSperre || b.ehrengerichtAusschluss))
    (oder b.gefahr b.keineGewaehr)

/-- § 42 Abs 2 Z 1, 3 und 4 (Altersgrenze 16 nach Z 1): die Tatsachen der Ausstellung. -/
def tatsachenErfuellt (b : Bewerber) : Bool :=
  16 ≤ b.lebensjahre && b.eignung && (!b.waffenAusnahmeNoetig || b.waffenAusnahmeVorhanden) && b.beitragNachgewiesen

/-- § 42 Abs 2: Die Jahresjagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. Feststehende
    Voraussetzungen schlagen die offene Wertung: fehlt eine Tatsache, ist das Ergebnis `nein`. -/
def jahresjagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (tatsachenErfuellt b)) (nicht (verweigerung b))

/-- Die Musterperson für die Beispiele: alle Tatsachen erfüllt, keine Verurteilung, Wertungen entschieden auf `nein`
    (also kein Verweigerungsgrund) bzw. wie angegeben. -/
def beispielBewerber (lebensjahre : Nat) (gefahr keineGewaehr : Wertung) : Bewerber where
  lebensjahre := lebensjahre
  eignung := true
  waffenAusnahmeNoetig := false
  waffenAusnahmeVorhanden := false
  beitragNachgewiesen := true
  vorsaetzlichVerurteilt := false
  jagdUebertretungSperre := false
  ehrengerichtAusschluss := false
  gefahr := gefahr
  keineGewaehr := keineGewaehr

/-- § 42 Abs 2 Z 1: Unter 16 Jahren scheidet die Karte aus, auch ohne jeden Verweigerungsgrund. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : jahresjagdkarte b = nein := by
  unfold jahresjagdkarte tatsachenErfuellt
  have h16 : ¬ (16 ≤ b.lebensjahre) := by omega
  simp [h16, ofBool, und]

/-- § 42 Abs 2 Z 1 an der Grenze: Mit 15 Jahren nein, mit 16 Jahren ja (alles andere erfüllt, keine Gefahr). -/
theorem grenze_sechzehn :
    jahresjagdkarte (beispielBewerber 15 nein nein) = nein ∧ jahresjagdkarte (beispielBewerber 16 nein nein) = ja := by
  decide

/-- § 44 Abs 1 Z 1: Eine feststehende Verurteilung verweigert die Karte, auch wenn Z 2 offen ist. -/
theorem feststehend_schlaegt_offen :
    jahresjagdkarte { beispielBewerber 30 offen nein with vorsaetzlichVerurteilt := true } = nein := by
  decide

/-- § 44 Abs 1 Z 1: Für jede Wertung der Z 2 und Z 4 ist die Karte bei feststehender Verurteilung `nein`. -/
theorem feststehend_verurteilt_nein (b : Bewerber) (h : b.vorsaetzlichVerurteilt = true) :
    jahresjagdkarte b = nein := by
  have hv : verweigerung b = ja := by
    unfold verweigerung
    simp [h, ofBool, oder]
  unfold jahresjagdkarte
  rw [hv]
  cases tatsachenErfuellt b <;> rfl

/-- § 44 Abs 1 Z 5: Ein Ausschluss durch das Ehrengericht verweigert die Karte, unabhängig von den Wertungen. -/
theorem ehrengericht_nein (b : Bewerber) (h : b.ehrengerichtAusschluss = true) :
    jahresjagdkarte b = nein := by
  have hv : verweigerung b = ja := by
    unfold verweigerung
    simp [h, ofBool, oder]
  unfold jahresjagdkarte
  rw [hv]
  cases tatsachenErfuellt b <;> rfl

/-- Eine offene Gefahrenprognose (§ 44 Abs 1 Z 2) lässt die Karte offen. -/
theorem offen_bei_offener_gefahr : jahresjagdkarte (beispielBewerber 30 offen nein) = offen := by
  decide

/-- Eine feststehende Tatsache schlägt eine offene Wertung auch beim Beitrag: ohne Nachweis `nein`. -/
theorem beitrag_fehlt_nein :
    jahresjagdkarte { beispielBewerber 30 offen offen with beitragNachgewiesen := false } = nein := by
  decide

/-- § 42 Abs 4: Unter 18 Jahren gilt die Begleitpflicht; ab 18 nicht mehr. -/
def begleitpflicht (b : Bewerber) : Bool := b.lebensjahre < 18

theorem begleitpflicht_grenze : begleitpflicht (beispielBewerber 17 nein nein) = true ∧
    begleitpflicht (beispielBewerber 18 nein nein) = false := by
  decide

/-! ## Jagdgastkarte (§ 41 Abs 2 lit b, § 48) -/

/-- § 41 Abs 2 lit b: Geltung für einen Kalendertag oder für zwei Wochen. -/
inductive Geltung where
  /-- Ein bestimmter Kalendertag, zur Teilnahme an Niederwildtreibjagden. -/
  | kalendertag
  /-- Die Dauer von zwei Wochen. -/
  | zweiWochen
  deriving DecidableEq, Repr

/-- Anzahl der Tage der Geltung (ein Kalendertag oder vierzehn Tage). -/
def Geltung.tage : Geltung → Nat
  | .kalendertag => 1
  | .zweiWochen => 14

/-- Die Tatsachen über den Gast (§ 48 Abs 1 und 3). Jedes Feld ist Pflicht. -/
structure Gast where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- Lehrling eines anerkannten Jagdbetriebes oder Schüler einer Försterschule (§ 48 Abs 1 Satz 1). -/
  lehrlingOderFoerstersch : Bool
  /-- Gültige Jahresjagdkarte eines österreichischen Bundeslandes (§ 48 Abs 3 Satz 1). -/
  jahreskarteOesterreich : Bool
  deriving Repr

/-- § 48 Abs 1 und 3: Die Gastkarte darf ausgestellt werden (`ja`), nicht (`nein`) oder ist offen (nur bei
    offener Verweigerung nach § 44). -/
def gastkarte (g : Gast) (verweigert : Wertung) : Wertung :=
  und (ofBool ((18 ≤ g.lebensjahre || g.lehrlingOderFoerstersch) && g.jahreskarteOesterreich)) (nicht verweigert)

/-- § 48 Abs 1: Unter 18 nur für Lehrlinge und Försterschüler; sonst scheidet die Gastkarte aus, für jede Verweigerung. -/
theorem gast_unter_18_ohne_ausnahme (g : Gast) (v : Wertung) (h : g.lebensjahre < 18)
    (hl : g.lehrlingOderFoerstersch = false) : gastkarte g v = nein := by
  unfold gastkarte
  have h18 : ¬ (18 ≤ g.lebensjahre) := by omega
  simp [h18, hl, ofBool, und]

/-- Das Beispiel der Gastkarte: 17 Jahre ohne Ausnahme (`nein`), 18 Jahre (`ja`), 17 Jahre als Lehrling (`ja`). -/
def gastBeispiel (lebensjahre : Nat) (lehrling : Bool) : Gast where
  lebensjahre := lebensjahre
  lehrlingOderFoerstersch := lehrling
  jahreskarteOesterreich := true

theorem gast_17_nein : gastkarte (gastBeispiel 17 false) nein = nein := by decide

/-- § 48 Abs 1: Lehrlinge sind von der Altersgrenze ausgenommen, nicht von der Jahresjagdkarte in Österreich. -/
theorem gast_lehrling_ohne_karte_nein :
    gastkarte { gastBeispiel 17 true with jahreskarteOesterreich := false } nein = nein := by decide

theorem gast_18_ja : gastkarte (gastBeispiel 18 false) nein = ja := by decide

theorem gast_lehrling_17_ja : gastkarte (gastBeispiel 17 true) nein = ja := by decide

/-- § 41 Abs 2 lit b: Die längste Geltung ist zwei Wochen (14 Tage), die kürzeste ein Kalendertag. -/
theorem geltung_tage : Geltung.kalendertag.tage = 1 ∧ Geltung.zweiWochen.tage = 14 := by decide

end AustrianLawLean.SbgJagdG.Jagdkarte
