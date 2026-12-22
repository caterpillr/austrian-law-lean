/-!
# NÖ Rettungsdienstgesetz 2017: Pflichtinhalte des Sprengelvertrags, Anerkennung, Kostenersatz, Strafrahmen (§ 3, § 7, § 11, § 12 NÖ RDG)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 22. Dezember 2026 (abgefragt am 22. Dezember 2026), CC BY 4.0.
NÖ Rettungsdienstgesetz 2017 – NÖ RDG, LGBl. Nr. 101/2016, zuletzt geändert durch LGBl. Nr. 64/2020 (Gesetzesnummer `20001142`).
Dokumentnummern (Landesnummern, NOR): § 3 `LNO40049792`, § 7 `LNO40021528`, § 11 `LNO40049800`, § 12 `LNO40021533`, § 14 `LNO40049803`.

Zitate:
* **§ 3 Abs 3 NÖ RDG (Auszug):** „Der Vertrag gemäß Abs. 1 hat jedenfalls zu enthalten: 1. die zu erbringende Leistung des regionalen
  Rettungs- und Krankentransportdienstes; 2. die Anzahl der Rettungsmittel (§ 2 Abs. 3 Z 2 und 3) samt betreibender Rettungsorganisation;
  3. Entgeltregelungen; 4. Regelungen zum Nachweis der effizienten, sparsamen und zweckmäßigen Mittelverwendung der beauftragen
  Rettungsorganisationen; 5. Regelungen zur Planung und Evaluierung der erforderlichen Fahrzeuge; 6. Regelungen zum Beitritt anerkannter
  Rettungsorganisationen zum Vertrag; 7. eine Mindestvertragslaufzeit von fünf Jahren und danach eine jährliche Kündigungsfrist zum
  Jahresende von einem Jahr.“
* **§ 3 Abs 5 NÖ RDG:** „Die Genehmigung ist zu versagen, wenn eine oder mehrere der Voraussetzungen des Abs. 3 nicht vorliegen.“
* **§ 7 Abs 2 NÖ RDG (Auszug):** „Voraussetzung zur Anerkennung als Rettungsorganisation ist, dass sie 1. statutengemäß regionale
  Rettungs- und Krankentransportdienste und/oder überregionale Rettungsdienste bereit stellt und dazu personell und technisch in der Lage
  ist, 2. die Mindesterfordernisse der gemäß § 8 zu erlassenden Verordnung erfüllt, 3. nachweist, dass die zu ihrer Vertretung berufenen
  Personen gerichtlich unbescholten sind und 4. über ausreichende finanzielle Mittel für den laufenden Betrieb verfügt.“
* **§ 7 Abs 4 NÖ RDG (Einleitung und Z 1 bis 4):** „Die Anerkennung als Rettungsorganisation ist zu entziehen, wenn 1. nachträglich
  bekannt wird, dass eine oder mehrere Voraussetzungen gemäß Abs. 2 von Anfang an nicht bestanden haben, 2. die Voraussetzungen gemäß
  Abs. 2 nach Erlassung des Anerkennungsbescheides weggefallen sind, 3. eine angemessene Frist zur Beseitigung von schwerwiegenden Mängeln
  trotz Androhung des Entzuges der Anerkennung als Rettungsorganisation ungenutzt verstrichen ist oder 4. die Rettungsorganisation
  wiederholt den Anordnungen der Leitstelle nicht Folge geleistet hat.“
* **§ 11 Abs 4 NÖ RDG:** „Kostenersatzpflicht besteht nur insoweit, als nicht durch Dritte, so insbesondere von Trägern der
  Sozialversicherung, der Sozialhilfe und der Bedarfsorientierten Mindestsicherung für die Hilfeleistung Ersatz an den NÖ
  Krankenanstaltensprengel geleistet wird. Weiters gebührt kein Kostenersatz, wenn der Patient auf dem Weg zum Krankenhaus verstorben ist.“
* **§ 12 Abs 2 NÖ RDG:** „Übertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe von € 500,- bis
  € 20.000,-, für den Fall der Uneinbringlichkeit der Geldstrafe mit einer Ersatzfreiheitsstrafe von zwei Tagen bis zu vier Wochen, zu
  bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Nicht gelesen und nicht zitiert: die Verordnungen nach § 8 und
§ 11 Abs 2 (Mindestausstattung, Kostensätze) und die Materialien.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 im RIS mit der Norm ‚RettungsdienstG NÖ‘ (Vwgh, Lvwg). Es gibt Entscheidungen; keine der
angesehenen Rechtssätze betrifft die hier modellierten Rechenregeln (§ 3 Abs 3 und 5, § 11 Abs 4, § 12):

* VwGH 17. 12. 2024, Ra 2023/11/0098 (ECLI:AT:VWGH:2024:RA2023110098.L11): zum Verhältnis von § 20 Abs 5 KFG 1967 zu §§ 2 und 7
  (nicht modelliert).
* VwGH 30. 9. 2002, 2001/11/0136, und 15. 10. 1986, 86/03/0080: zum früheren NÖ Rettungsdienstgesetz 1974.
* LVwG Niederösterreich, LVwG-AV-573/001-2026, LVwG-AV-460/001-2026 und LVwG-AV-1139/001-2025, führt das RIS unter diesem
  Gesetz (gelesen: Rechtssätze und der Spruch samt Schluss der Begründung von LVwG-AV-573/001-2026, das die Abweisung eines
  Anerkennungsantrags wegen fehlender Voraussetzungen des § 7 Abs 2 bestätigt).

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Ein fehlender Pflichtinhalt macht die Versagung zwingend (`genehmigungZuVersagen_gdw`):** Der Vertrag
  muss alle sieben Punkte des § 3 Abs 3 enthalten; fehlt einer, ist nach § 3 Abs 5 zu versagen. Die Vollständigkeit ist hier nur als
  Vorhandensein eines Punktes gemodelt, nicht als inhaltliche Güte (Lesart).
* **Die Mindestlaufzeit ist eine scharfe Grenze (`noe_laufzeit_grenze`):** Vier Jahre Laufzeit führen zur Versagung, fünf nicht
  (bei sonst vollständigem Vertrag).
* **Kostenersatz nur für den ungedeckten Rest (`noe_ersatz_grenze`, `noe_ersatz_le_kosten`):** Wird ein Betrag von Dritten bezahlt, mindert er
  den Ersatz; ist er gleich den Kosten oder höher, entfällt der Ersatz (`ersatz_drittzahlung_voll`). Die Kosten sind Eingabe in Cent.
* **Strafrahmen des § 12 Abs 2 (`noe_geldstrafe_grenzen`, `ersatzfreiheit_grenzen`):** 500 bis 20 000 Euro; die Ersatzfreiheitsstrafe liegt
  zwischen zwei Tagen und vier Wochen (als 28 Tage gezählt, Lesart).
* **Gerichtszuständigkeit geht vor (`keine_uebertretung_bei_gericht`):** Liegt eine Zuständigkeit der Gerichte vor, ist die Tat keine
  Verwaltungsübertretung nach § 12 Abs 1, auch wenn ein Tatbestand erfüllt ist; ob sie dann strafbar ist, sagt das Modell nicht.

## Nicht modelliert

* **§ 1 (Anwendungsbereich) und § 2 (Begriffsbestimmungen).**
* Die außerordentliche Milderung nach § 20 VStG (Unterschreiten der Mindeststrafe) und die übrigen allgemeinen Regeln des VStG.
* **§ 3 Abs 1, 2, 4 NÖ RDG:** Sicherstellung durch den Krankenanstaltensprengel und Vertragsabschluss als Aufgabe; die Genehmigung nach
  Abs 4 (Gültigkeit des Vertrags) ist nur insoweit modelliert, als Abs 5 die Versagung vorschreibt.
* **§ 3 Abs 3 Z 1 bis 6 (Inhalt):** Nur das Vorhandensein der Regelung ist Eingabe; ob die Regelung sachgerecht ist, bleibt offen.
* **§ 4 (überregionaler Rettungsdienst), § 5 (Leitstelle), § 6 (besonderer Rettungsdienst), § 8 (Mindestausstattung per Verordnung).**
* **§ 7 Abs 3 (Bedingungen, Befristungen, Auflagen) und Abs 5 (Mitteilungspflicht).**
* **§ 9 Abs 2 und 3 (Aufsicht, Überprüfung alle drei Jahre):** Keine Rechtsfolge im Modell.
* **§ 10 (Beitragsleistung der Gemeinden):** Beitragsatz, Steigerungsfaktor nach § 70 NÖ KAG und Verteilung nicht modelliert.
* **§ 11 Abs 2 und 3:** Höhe des Kostenersatzes (Verordnung nach Kilometern und Fahrzeugkategorie) und die Bescheidvorschreibung nach
  „vier Wochen“. Ob das Fristende auf einen Samstag, Sonntag oder Feiertag fällt und wie es sich dann verschiebt (§ 903 ABGB),
  steht im Text nicht; deshalb ist die Frist hier nicht als Tageszahl modelliert.
* **§ 12 Abs 1 Z 4 („ohne Notwendigkeit vorsätzlich“) und Z 5:** Die Tatbestandsmerkmale sind als Tatsachen Eingaben, nicht Wertungen.
* **§ 13 (Aufgaben des Sprengels, Vorsitz):** Organisationsnorm ohne eigene Zahl oder Frist.
* **§ 14 (Übergangs- und Schlussbestimmungen):** Nicht modelliert sind die Anerkennungsfiktion für Bestandsorganisationen (Abs 3), die
  Eintrittsregel des Sprengels in bestehende Verträge zum 1. Jänner 2021 (Abs 10) und die Übergangsfrist für die Anerkennung (Abs 4, bis
  31. Dezember 2017, abgelaufen).
-/
-- Modultabelle: §§ 3, 7, 11, 12 NÖ RDG | `genehmigungZuVersagen`, `noe_laufzeit_grenze`, `ersatzBetrag`, `keine_uebertretung_bei_gericht`

namespace AustrianLawLean.NoeRDG.Rettungsdienst

/-- § 3 Abs 3 NÖ RDG: die Pflichtinhalte des Vertrags zwischen dem Sprengel und den Rettungsorganisationen.
Jedes Feld ist eine Tatsache, die aus dem Vertrag abzulesen ist; es gibt bewusst keine Voreinstellung.
`laufzeitJahre` ist die Mindestvertragslaufzeit (Z 7), `kuendigungJahre` die Kündigungsfrist danach (Z 7). -/
structure Vertrag where
  leistung : Bool
  anzahlRettungsmittel : Bool
  entgelt : Bool
  nachweisMittelverwendung : Bool
  planungFahrzeuge : Bool
  beitritt : Bool
  laufzeitJahre : Nat
  kuendigungJahre : Nat
  kuendigungZumJahresende : Bool

/-- § 3 Abs 3 Z 1 bis 7 NÖ RDG: alle sieben Pflichtinhalte sind vorhanden. Z 7 verlangt eine Mindestlaufzeit von fünf Jahren, danach
eine jährliche Kündigung zum Jahresende mit einem Jahr Frist. Lesart: „Mindestvertragslaufzeit von fünf Jahren“ wird als mindestens
fünf Jahre gelesen, „Kündigungsfrist … von einem Jahr“ als genau ein Jahr (`kuendigungJahre = 1`), so dass das Modell auch eine andere
Frist als Fehlen des Pflichtinhalts behandelt (Lesart, `andere_frist_als_lesart`). -/
def pflichtinhaltVollstaendig (v : Vertrag) : Bool :=
  v.leistung && v.anzahlRettungsmittel && v.entgelt && v.nachweisMittelverwendung && v.planungFahrzeuge && v.beitritt
    && 5 ≤ v.laufzeitJahre && v.kuendigungJahre = 1 && v.kuendigungZumJahresende

/-- § 3 Abs 5 NÖ RDG: „Die Genehmigung ist zu versagen, wenn eine oder mehrere der Voraussetzungen des Abs. 3 nicht vorliegen.“
`genehmigungZuVersagen` heißt, dass die Versagung vorgeschrieben ist. -/
def genehmigungZuVersagen (v : Vertrag) : Bool :=
  !pflichtinhaltVollstaendig v

/-- Beispielvertrag, der alle Pflichtinhalte erfüllt (Mindestlaufzeit genau fünf Jahre, Kündigung ein Jahr zum Jahresende). -/
def mustervertrag : Vertrag :=
  { leistung := true, anzahlRettungsmittel := true, entgelt := true, nachweisMittelverwendung := true,
    planungFahrzeuge := true, beitritt := true, laufzeitJahre := 5, kuendigungJahre := 1,
    kuendigungZumJahresende := true }

/-- Die Versagung hängt an einer Pflichtangabe: fehlt die Regelung zum Beitritt, ist zu versagen. -/
theorem fehlender_beitritt_versagt :
    genehmigungZuVersagen { mustervertrag with beitritt := false } = true := by decide

/-- Nicht-Leerheit: der Mustervertrag ist vollständig und wird nicht versagt. -/
theorem muster_nicht_versagt : genehmigungZuVersagen mustervertrag = false := by decide

/-- Lesart zu Z 7: auch eine Kündigungsfrist von zwei Jahren erfüllt im Modell den Pflichtinhalt nicht, ebenso wenig eine Kündigung nicht
zum Jahresende. -/
theorem andere_frist_als_lesart :
    genehmigungZuVersagen { mustervertrag with kuendigungJahre := 2 } = true ∧
      genehmigungZuVersagen { mustervertrag with kuendigungZumJahresende := false } = true := by decide

/-- Grenze der Mindestlaufzeit: vier Jahre werden versagt, fünf Jahre (der erste zulässige Wert) nicht. -/
theorem noe_laufzeit_grenze :
    genehmigungZuVersagen { mustervertrag with laufzeitJahre := 4 } = true ∧
      genehmigungZuVersagen { mustervertrag with laufzeitJahre := 5 } = false := by decide

/-- Ausgewiesen (Entfaltung der Definition): nach § 3 Abs 5 zu versagen genau dann, wenn nicht alle Pflichtinhalte nach Abs 3 vorliegen. -/
theorem genehmigungZuVersagen_gdw (v : Vertrag) :
    genehmigungZuVersagen v = true ↔ pflichtinhaltVollstaendig v = false := by
  simp [genehmigungZuVersagen]

example : genehmigungZuVersagen { mustervertrag with leistung := false } = true :=
  (genehmigungZuVersagen_gdw _).mpr (by decide)

/-- § 7 Abs 2 NÖ RDG: die vier Voraussetzungen der Anerkennung (Tatsachen). `leistungsfaehig` ist Z 1: „statutengemäß“ Leistungen
bereitstellen und dazu personell und technisch in der Lage sein. -/
structure Anerkennung where
  leistungsfaehig : Bool
  mindesterfordernisseErfuellt : Bool
  vertreterUnbescholten : Bool
  finanzielleMittel : Bool

/-- § 7 Abs 2 NÖ RDG: alle vier Voraussetzungen zusammen. -/
def anerkennungsvoraussetzungenErfuellt (a : Anerkennung) : Bool :=
  a.leistungsfaehig && a.mindesterfordernisseErfuellt && a.vertreterUnbescholten && a.finanzielleMittel

/-- Nicht-Leerheit: alle vier Voraussetzungen erfüllt; fehlt die finanzielle Deckung (Z 4), ist die Anerkennung nicht möglich. -/
theorem anerkennung_muster : anerkennungsvoraussetzungenErfuellt ⟨true, true, true, true⟩ = true ∧
    anerkennungsvoraussetzungenErfuellt ⟨true, true, true, false⟩ = false := by decide

/-- § 7 Abs 4 NÖ RDG: die vier Gründe, bei denen die Anerkennung zu entziehen ist. Jeder Grund reicht allein (`wenn`). -/
structure Entzugsgrund where
  vonAnfangNichtBestanden : Bool
  nachtraeglichWeggefallen : Bool
  maengelFristUngenutzt : Bool
  anordnungenWiederholtNichtBefolgt : Bool

/-- § 7 Abs 4 NÖ RDG: Entzug, sobald einer der vier Gründe vorliegt. -/
def entzugZuVerfuegen (g : Entzugsgrund) : Bool :=
  g.vonAnfangNichtBestanden || g.nachtraeglichWeggefallen || g.maengelFristUngenutzt || g.anordnungenWiederholtNichtBefolgt

example : entzugZuVerfuegen ⟨true, false, false, false⟩ = true ∧ entzugZuVerfuegen ⟨false, true, false, false⟩ = true ∧
    entzugZuVerfuegen ⟨false, false, true, false⟩ = true := by decide

/-- Nicht-Leerheit: ein Grund allein genügt (hier Z 4), und ohne jeden Grund wird nicht entzogen. -/
theorem entzug_z4_allein : entzugZuVerfuegen ⟨false, false, false, true⟩ = true := by decide

theorem entzug_ohne_grund : entzugZuVerfuegen ⟨false, false, false, false⟩ = false := by decide

/-- § 11 Abs 4 NÖ RDG: der Kostenersatz deckt nur den Rest, den Dritte nicht zahlen (`insoweit`). Beträge in Cent. Der Betrag ist
abgeschnitten bei null, weil ein Rest nicht negativ sein kann. Kein Kostenersatz, wenn die Person auf dem Weg zum Krankenhaus verstorben
ist (letzter Satz des Abs 4). Die Höhe der Kosten nach der Verordnung des Sprengels (Abs 2) ist Eingabe. -/
def ersatzBetrag (kostenCent drittzahlungCent : Nat) (aufDemWegVerstorben : Bool) : Nat :=
  if aufDemWegVerstorben then 0 else kostenCent - drittzahlungCent

/-- Der Ersatz übersteigt nie die Kosten (Satz über alle Beträge und Fälle). -/
theorem noe_ersatz_le_kosten (k d : Nat) (v : Bool) : ersatzBetrag k d v ≤ k := by
  unfold ersatzBetrag
  split <;> omega

/-- Wird ein Betrag gleich oder höher von Dritten bezahlt, entfällt der Ersatz. -/
theorem ersatz_drittzahlung_voll (k d : Nat) (h : k ≤ d) : ersatzBetrag k d false = 0 := by
  unfold ersatzBetrag
  simp
  omega

example : ersatzBetrag 500 900 false = 0 := ersatz_drittzahlung_voll _ _ (by decide)
example : ersatzBetrag 500 100 false ≤ 500 := noe_ersatz_le_kosten _ _ _

/-- Beispiel: 100,00 Euro Kosten, 40,00 Euro von der Sozialversicherung, Rest 60,00 Euro. -/
example : ersatzBetrag 10000 4000 false = 6000 := by decide

/-- Grenze: 100,00 Euro Kosten mit 99,99 Euro Drittzahlung ergeben 1 Cent; bei voller Drittzahlung 0. -/
theorem noe_ersatz_grenze : ersatzBetrag 10000 9999 false = 1 ∧ ersatzBetrag 10000 10000 false = 0 := by decide

/-- Der Tod auf dem Weg zum Krankenhaus schließt den Ersatz aus, auch ohne Drittzahlung. -/
theorem verstorben_kein_ersatz : ersatzBetrag 10000 0 true = 0 := by decide

/-- § 12 Abs 2 NÖ RDG: Geldstrafe von 500 Euro bis 20 000 Euro, in Cent 50 000 bis 2 000 000 (beide Grenzen eingeschlossen). -/
def geldstrafeImRahmen (cent : Nat) : Bool :=
  50000 ≤ cent && cent ≤ 2000000

/-- § 12 Abs 2 NÖ RDG: Ersatzfreiheitsstrafe von zwei Tagen bis zu vier Wochen. Vier Wochen als 28 Tage gezählt (Lesart der Zählweise). -/
def ersatzfreiheitImRahmen (tage : Nat) : Bool :=
  2 ≤ tage && tage ≤ 28

/-- Grenzen der Geldstrafe: 49 999 Cent sind zu wenig, 50 000 Cent gerade noch zulässig; 2 000 000 Cent zulässig, 2 000 001 nicht. -/
theorem noe_geldstrafe_grenzen :
    geldstrafeImRahmen 49999 = false ∧ geldstrafeImRahmen 50000 = true ∧
      geldstrafeImRahmen 2000000 = true ∧ geldstrafeImRahmen 2000001 = false := by decide

/-- Grenzen der Ersatzfreiheitsstrafe: ein Tag ist zu wenig, zwei Tage und 28 Tage gerade zulässig, 29 Tage nicht. -/
theorem ersatzfreiheit_grenzen :
    ersatzfreiheitImRahmen 1 = false ∧ ersatzfreiheitImRahmen 2 = true ∧
      ersatzfreiheitImRahmen 28 = true ∧ ersatzfreiheitImRahmen 29 = false := by decide

/-- § 12 Abs 1 NÖ RDG: die fünf Tatbestände der Verwaltungsübertretung (Z 1 bis 5). -/
structure Verstoss where
  sichAlsOrganisationAusgegeben : Bool
  nichtEntsprechendeOrganisation : Bool
  mangelNichtBehoben : Bool
  vorsaetzlichUnnoetigesRettungsereignis : Bool
  rettungsereignisVereitelt : Bool
  rettungsereignisBehindert : Bool

/-- § 12 Abs 1 NÖ RDG: eine Verwaltungsübertretung liegt vor, wenn einer der fünf Tatbestände erfüllt ist und keine Zuständigkeit der
Gerichte besteht („sofern keine Zuständigkeit der Gerichte vorliegt“). -/
def verwaltungsuebertretung (v : Verstoss) (gerichtszustaendig : Bool) : Bool :=
  !gerichtszustaendig &&
    (v.sichAlsOrganisationAusgegeben || v.nichtEntsprechendeOrganisation || v.mangelNichtBehoben ||
      v.vorsaetzlichUnnoetigesRettungsereignis || v.rettungsereignisVereitelt || v.rettungsereignisBehindert)

/-- Satz: Liegt eine Zuständigkeit der Gerichte vor, ist die Tat nie Verwaltungsübertretung nach § 12 NÖ RDG (strafbar bleibt sie dann
nach dem Gerichtsrecht; das Modell sagt dazu nichts). -/
theorem keine_uebertretung_bei_gericht (v : Verstoss) : verwaltungsuebertretung v true = false := by
  simp [verwaltungsuebertretung]

example : verwaltungsuebertretung ⟨true, false, false, false, false, false⟩ true = false := keine_uebertretung_bei_gericht _

/-- Nicht-Leerheit: der Tatbestand der Z 5 (Vereiteln) allein reicht, ohne Gerichtszuständigkeit. -/
theorem z5_allein_strafbar :
    verwaltungsuebertretung ⟨false, false, false, false, true, false⟩ false = true := by decide

end AustrianLawLean.NoeRDG.Rettungsdienst
