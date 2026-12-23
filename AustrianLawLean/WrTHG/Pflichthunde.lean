import AustrianLawLean.WrTHG.Hundefuehrschein
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Tierhaltegesetz: Welche Hunde sind hundeführscheinpflichtig? (§ 5a Abs 2 und 10, Verordnung LGBl. Nr. 33/2010)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (Landesrecht Wien), CC BY 4.0. Wiener Tierhaltegesetz § 5a
(`LWI40016668`); historisch § 5a in der Fassung vom 1. Jänner 2018 (`LWI40010416`). Verordnung der Wiener Landesregierung über
die Festlegung von hundeführscheinpflichtigen Hunden, LGBl. Nr. 33/2010, Promulgationsklausel (`LWI40004144`) und § 1
(`LWI40004142`).

**Geltungsbeginn:** § 5a in dieser Fassung (LGBl. Nr. 6/2024) seit 8. Februar 2024, die Verordnung LGBl. Nr. 33/2010 seit 1. Juli
2010; für Sachverhalte davor ist nicht modelliert.

## Zitate

* **§ 5a Abs 2:** „Der Magistrat hat durch Verordnung festzulegen, welche Hunde und Kreuzungen dieser Hunde untereinander bzw. mit
  anderen Hunden als hundeführscheinpflichtig gemäß Abs. 1 anzusehen sind.“
* **§ 5a Abs 2 in der Fassung vom 1. Jänner 2018 (historisch, `LWI40010416`):** „Die Landesregierung hat durch Verordnung
  festzulegen, welche Hunde und Kreuzungen dieser Hunde untereinander bzw. mit anderen Hunden als hundeführscheinpflichtig gemäß
  Abs. 1 anzusehen sind.“
* **§ 5a Abs 10:** „Die Behörde hat die Frage, ob es sich bei einem Hund um einen gemäß Abs. 2 handelt, nach dem äußeren
  Erscheinungsbild des Hundes vorzunehmen. Ergibt die Prüfung Anhaltspunkte, die die Annahme rechtfertigen, dass es sich um einen
  Hund gemäß Abs. 2 handelt, gilt der Hund als hundeführscheinpflichtiger Hund, sofern nicht der Hundehalter bzw. die Hundehalterin
  durch eine fachtierärztliche Begutachtung nachweist, dass es sich nicht um einen Hund gemäß Abs. 2 handelt.“
* **Verordnung LGBl. Nr. 33/2010, Promulgationsklausel (`LWI40004144`):** „Verordnung der Wiener Landesregierung über die
  Festlegung von hundeführscheinpflichtigen Hunden“, „Auf Grund des § 5a Abs. 2 des Wiener Tierhaltegesetzes, LGBl. für Wien
  Nr. 39/1987, zuletzt geändert durch das Gesetz LGBl. für Wien Nr. 29/2010, wird verordnet:“
* **Verordnung LGBl. Nr. 33/2010, § 1 (`LWI40004142`):** „Folgende Hunde und Kreuzungen dieser Hunde untereinander bzw. mit anderen
  Hunden gelten als hundeführscheinpflichtig gemäß § 5a Abs. 1 Wiener Tierhaltegesetz, LGBl. für Wien Nr. 39/1987, zuletzt
  geändert durch das Gesetz LGBl. für Wien Nr. 29/2010: Bullterrier, Staffordshire Bullterrier, American Staffordshire Terrier,
  Mastino Napoletano, Mastin Espanol, Fila Brasileiro, Mastiff, Bullmastiff, Tosa Inu, Pit Bull Terrier, Rottweiler, Dogo
  Argentino (Argentinischer Mastiff).“

Quelle aller Normzitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

**VfGH 9. 3. 2011, G60/10, V80/10** (`ECLI:AT:VFGH:2011:G60.2010`; zur Fassung LGBl. Nr. 29/2010): Die Anträge auf Aufhebung des
§ 5a Abs 1 und 2 und des Wortes ‚American Staffordshire Terrier‘ in § 1 der Verordnung wurden abgewiesen, die übrigen Anträge
zurückgewiesen. Abs 2 bestimmt den Verordnungsinhalt hinreichend (Punkte 2.1.3 bis 2.1.5). Zur Auslegung der Kreuzungen oder zu
Abs 10 ist daraus nichts übernommen.

Abgefragt: `ris.py judikatur --suchworte "hundeführscheinpflichtig"` in den Rechtssätzen beim VwGH (0 Treffer) und bei den
Landesverwaltungsgerichten (28 Treffer, alle Verwaltungsgericht Wien), `"TierhalteG Wr §5a"` beim VwGH (0 Treffer),
`"TierhalteG Wr §5a Abs10"` und `--suchworte "Festlegung von hundeführscheinpflichtigen Hunden"` beim Verwaltungsgericht Wien
(11. 12. 2026); `--suchworte "Hundeführschein" --entscheidungstexte` beim VfGH (3 Treffer, 22. 12. 2026; die beiden anderen betreffen
Niederösterreich). In den Entscheidungstexten des VwGH (23. 12. 2026) ergeben
‚hundeführscheinpflichtig‘ 0, ‚Hundeführschein‘ und ‚Hundeführscheinprüfung‘ zusammen 2 Treffer, beide gelesen: Ra 2026/02/0125,
14. 9. 2026 (`ECLI:AT:VWGH:2026:RA2026020125.L00`, Tierhalteverbot nach § 4 Abs 1) und Ra 2022/02/0223, 3. 1. 2023
(`ECLI:AT:VWGH:2023:RA2022020223.L00`, Revision zurückgewiesen; wer im konkreten Fall Verwahrer war). Zu den Kreuzungen und zu Abs 10
sagen beide nichts. Die folgenden Erkenntnisse des Verwaltungsgerichts Wien
(eines Landesverwaltungsgerichts, kein Höchstgericht) sind im Volltext gelesen:

* **VGW-001/016/11933/2021, 22. 9. 2021** (`ECLI:AT:LVWGWI:2021:VGW.001.016.11933.2021`): Ein Hund, den drei Amtstierärzte als
  „American Staffordshire Terrier“ oder als Kreuzung mit Beteiligung eines Pit Bull Terriers einstuften, ist hundeführscheinpflichtig,
  »zumal auch Kreuzungen der obzitierten Hunderassen vom Gesetz bzw. der Verordnung erfasst werden« (`kreuzung_mit_gelistetem_ja`).
* **VGW-001/004/4420/2018, 9. 5. 2019** (`ECLI:AT:LVWGWI:2019:VGW.001.004.4420.2018`): Der Beschwerdeführer (Verwahrer; Halterin war
  seine Ehefrau) behauptete, der Hund sei kein Listenhund, sondern ein Cane Corso; ein fachtierärztliches Gutachten legte er trotz
  Gelegenheit nicht vor. »Wenn der Beschwerdeführer selbst das Vorliegen
  einer fachtierärztlichen Begutachtung behauptet, wäre es an ihm gelegen, diese beizuschaffen. Da der Hund sohin mangels Vorlage
  einer entsprechenden fachtierärztlichen Begutachtung gemäß § 5a Abs. 10 Wiener Tierhaltegesetz als hundeführscheinpflichtiger Hund
  gilt, ist der jeweilige objektive Tatbestand der vorgeworfenen Delikte erfüllt.« (`anhaltspunkte_ohne_gutachten`,
  `erscheinungsbild_vor_abstammung`).
* **VGW-001/042/1418/2021, 25. 6. 2021** (`ECLI:AT:LVWGWI:2021:VGW.001.042.1418.2021`): Zum „Miniature Bullterrier“ stellt das
  Gericht fest, dass es sich um »eine eigene Hunderasse handelt, welche nicht in der Liste der hundeführscheinpflichten Hunde der
  Verordnung der Wiener Landesregierung über die Festlegung von hundeführscheinpflichtigen Hunden angeführt ist«; das Verfahren wurde
  eingestellt. Die Rasse stellte das Gericht nach den vorgelegten Urkunden und der Anmeldung zur Hundesteuer fest (»Zur
  Rasseneinstufung war mangels gegenteiliger Beweismittel den Angaben anlässlich der Anmeldung zur Hundesteuer zu folgen«), ohne
  fachtierärztliches Gutachten und ohne Abs 10 zu erörtern (`miniatur_bullterrier_nicht_gelistet`).

## Befunde

* **Zwölf Rassen und ihre Kreuzungen mit einem Elternteil dieser Rassen (`gelistet`, `kreuzung_mit_gelistetem_ja`):** Für jede der
  zwölf Rassen der Verordnung gilt: Eine Kreuzung mit einem reinrassigen Elternteil dieser Rasse ist hundeführscheinpflichtig, gleich
  welcher Hund der andere Elternteil ist. Das trägt der Wortlaut („Kreuzungen dieser Hunde untereinander bzw. mit anderen Hunden“)
  und VGW-001/016/11933/2021.
* **Nur gelistete Vorfahren: `ja`, gleich wie tief der Stammbaum angegeben ist (`nur_gelistet_ja`, `rein_erweitert`):** Ein
  reinrassiger Rottweiler ergibt `ja`, ob er als reinrassig oder mit Eltern und Großeltern eingegeben wird; ebenso ein Hund, dessen
  Vorfahren alle gelisteten Rassen angehören (etwa American Staffordshire Terrier und Pit Bull Terrier über zwei Generationen):
  Das zählt im Modell zu den „Kreuzungen dieser Hunde untereinander“ (Lesart für mehrere Generationen).
* **Ohne gelisteten Vorfahren steht „nein“ fest (`nein_gdw`):** Die Verordnung erfasst einen Hund genau dann sicher nicht, wenn in
  seiner (im Modell angegebenen) Abstammung keine der zwölf Rassen vorkommt. Der Miniature Bullterrier ist eine eigene Rasse und
  nicht gelistet (VGW-001/042/1418/2021, `miniatur_bullterrier_nicht_gelistet`).
* **Offen bleibt nur die spätere Generation mit fremdem Blut (`offen_nur_spaetere_generation`):** Hat kein Elternteil nur gelistete
  Vorfahren, kommt aber weiter oben eine gelistete Rasse vor (etwa ein Elternteil ist selbst eine Rottweiler-Labrador-Kreuzung), sagt
  der Wortlaut nicht, ob das noch eine „Kreuzung dieser Hunde“ ist. Das Modell gibt dann `offen` (Lesart; keine Entscheidung dazu
  gefunden; VGW-001/016/11933/2021 spricht von einer Kreuzung „mit der Beteiligung“ eines gelisteten Hundes, ohne Generation).
* **§ 5a Abs 10: Anhaltspunkte aus dem Erscheinungsbild gehen einer unverdächtigen Abstammung vor, das Gutachten geht allem vor
  (`einstufung`, `anhaltspunkte_ohne_gutachten`, `gutachten_entscheidet`, `erscheinungsbild_vor_abstammung`):** Rechtfertigt das äußere
  Erscheinungsbild die Annahme, gilt der Hund als hundeführscheinpflichtig, auch wenn seine Abstammung keine gelistete Rasse zeigt;
  nur ein fachtierärztliches Gutachten, das der Halter beibringt, widerlegt das. In der Gegenrichtung gilt das nicht: Ohne
  Anhaltspunkte entscheidet im Modell die Abstammung (`ohne_anhaltspunkte_abstammung`, Annahme 4). Die Einstufung ist monoton in beiden Wertungen
  (`einstufung_monoton`): Wer eine offene Wertung später entscheidet, ändert kein schon feststehendes Ergebnis.
* **Verordnungsgeber:** Die Verordnung wurde 2010 von der Landesregierung erlassen; § 5a Abs 2 nennt heute den Magistrat. Nach § 15
  Abs 8 Wiener Tierhaltegesetz bleiben die Verordnungen „über die Festlegung von hundeführscheinpflichtigen Hunden, LGBl. für Wien
  Nr. 33/2010“ und die Hundeführscheinverordnung „jeweils als Verordnungen des Magistrates“ (`LWI40015515`, Zitate gekürzt); eine
  Neuerlassung ist dafür nicht nötig.

**Annahmen:** (1) Die Abstammung ist eine Eingabe (Stammbaum oder Feststellung); ob sie stimmt, prüft das Modell nicht. (2) Ein Hund
„dieser Hunde“ ist im Modell ein Hund, dessen angegebene Vorfahren alle gelisteten Rassen angehören (reinrassig oder untereinander
gekreuzt); eine Kreuzung eines solchen Hundes „mit anderen Hunden“ heißt: mindestens ein Elternteil ist ein solcher Hund (Lesart des Wortlauts; die
Entscheidungen oben betreffen solche Hunde oder lassen die Generation offen). (3) Ob das Erscheinungsbild Anhaltspunkte ergibt, ist eine
Wertung der Behörde (`Wertung`); ob ein Gutachten vorliegt, das den Abs-2-Hund ausschließt, ist eine Tatsache (`Bool`). (4) Ohne
Anhaltspunkte aus dem Erscheinungsbild entscheidet die Abstammung (Lesart; Abs 10 Satz 1 sagt, die Frage sei „nach dem äußeren
Erscheinungsbild des Hundes vorzunehmen“, und regelt in Satz 2 nur den Fall mit Anhaltspunkten).

## Nicht modelliert

* Die Übergangsbestimmungen des § 15 außer Abs 8.

* Das Zuchtverbot (§ 5a Abs 13) und die Frage, ob es auch Kreuzungen erfasst.
* Wie die Behörde das Erscheinungsbild prüft (Amtstierarzt, Organ der Hundestaffel) und welche Anforderungen ein fachtierärztliches
  Gutachten erfüllen muss.
* Das Verschulden beim Irrtum über die Rasse (VGW-001/042/1418/2021 nimmt hilfsweise einen entschuldigenden Rechtsirrtum an) und die
  Strafen (siehe `Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5a Abs 2 und 10 Wiener Tierhaltegesetz, Verordnung LGBl. Nr. 33/2010 (zwölf Rassen und Kreuzungen), Verwaltungsgericht Wien | `kreuzung_mit_gelistetem_ja`, `nein_gdw`, `offen_nur_spaetere_generation`, `einstufung_monoton`, `einstufung_lesarten`

namespace AustrianLawLean.WrTHG.Pflichthunde

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Rassen der Verordnung -/

/-- Hunderassen: die zwölf Rassen aus § 1 der Verordnung LGBl. Nr. 33/2010, dazu der Miniature Bullterrier (nach
    VGW-001/042/1418/2021 eine eigene, nicht gelistete Rasse) und alle anderen Rassen (`sonstige`). -/
inductive Rasse where
  /-- „Bullterrier“. -/
  | bullterrier
  /-- „Staffordshire Bullterrier“. -/
  | staffordshireBullterrier
  /-- „American Staffordshire Terrier“. -/
  | americanStaffordshireTerrier
  /-- „Mastino Napoletano“. -/
  | mastinoNapoletano
  /-- „Mastin Espanol“. -/
  | mastinEspanol
  /-- „Fila Brasileiro“. -/
  | filaBrasileiro
  /-- „Mastiff“. -/
  | mastiff
  /-- „Bullmastiff“. -/
  | bullmastiff
  /-- „Tosa Inu“. -/
  | tosaInu
  /-- „Pit Bull Terrier“. -/
  | pitBullTerrier
  /-- „Rottweiler“. -/
  | rottweiler
  /-- „Dogo Argentino (Argentinischer Mastiff)“. -/
  | dogoArgentino
  /-- Miniature Bullterrier: nach VGW-001/042/1418/2021 eine eigene Rasse, nicht in der Verordnung. -/
  | miniaturBullterrier
  /-- Jede andere Rasse (etwa Labrador, Schäferhund, Pudel). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 der Verordnung: `true` für die zwölf dort genannten Rassen. -/
def gelistet : Rasse → Bool
  | .miniaturBullterrier => false
  | .sonstige => false
  | _ => true

/-- Die zwölf Rassen der Verordnung als Liste, in der Reihenfolge von § 1. -/
def liste : List Rasse :=
  [.bullterrier, .staffordshireBullterrier, .americanStaffordshireTerrier, .mastinoNapoletano, .mastinEspanol, .filaBrasileiro,
   .mastiff, .bullmastiff, .tosaInu, .pitBullTerrier, .rottweiler, .dogoArgentino]

/-- Die Verordnung nennt genau zwölf Rassen, und `gelistet` trifft genau die Rassen dieser Liste (ausgewiesen: die Liste ist
    abgeschrieben, der Satz prüft nur, dass `gelistet` und `liste` übereinstimmen). -/
theorem zwoelf_rassen :
    liste.length = 12 ∧ ∀ r : Rasse, gelistet r = true ↔ r ∈ liste := by
  refine ⟨rfl, ?_⟩
  intro r
  cases r <;> simp [gelistet, liste]

/-- VGW-001/042/1418/2021: Der Miniature Bullterrier ist eine eigene Rasse und steht nicht in der Verordnung, der Bullterrier
    schon. -/
theorem miniatur_bullterrier_nicht_gelistet :
    gelistet .miniaturBullterrier = false ∧ gelistet .bullterrier = true := by
  decide

/-! ## Abstammung und Kreuzungen (§ 5a Abs 2, § 1 der Verordnung) -/

/-- Die Abstammung eines Hundes: reinrassig oder eine Kreuzung zweier Elternteile, die selbst reinrassig oder gekreuzt sein
    können. -/
inductive Abstammung where
  /-- Reinrassig. -/
  | rein (r : Rasse)
  /-- Kreuzung aus zwei Elternteilen. -/
  | kreuzung (vater mutter : Abstammung)
  deriving Repr

/-- Kommt in der Abstammung irgendwo eine gelistete Rasse vor? -/
def enthaeltGelistet : Abstammung → Bool
  | .rein r => gelistet r
  | .kreuzung a b => enthaeltGelistet a || enthaeltGelistet b

/-- Gehören alle angegebenen Vorfahren gelisteten Rassen an (ein Hund „dieser Hunde“ in § 1 der Verordnung, Annahme 2)? -/
def nurGelistet : Abstammung → Bool
  | .rein r => gelistet r
  | .kreuzung a b => nurGelistet a && nurGelistet b

/-- § 5a Abs 2 mit § 1 der Verordnung: Erfasst die Verordnung den Hund?
    * reinrassig: `ja` für die zwölf Rassen, sonst `nein`;
    * nur gelistete Vorfahren, gleich in wie vielen Generationen angegeben: `ja` („Kreuzungen dieser Hunde untereinander“, Annahme 2);
    * Kreuzung, bei der ein Elternteil nur gelistete Vorfahren hat: `ja` („Kreuzungen dieser Hunde … mit anderen Hunden“, Annahme 2);
    * Kreuzung ohne solchen Elternteil, aber mit gelisteter Rasse weiter oben in der Abstammung: `offen` (Lesart: der Wortlaut
      entscheidet nicht, ob das noch eine Kreuzung „dieser Hunde“ ist);
    * keine gelistete Rasse in der Abstammung: `nein` (feststehend). -/
def nachVerordnung : Abstammung → Wertung
  | .rein r => if gelistet r then .ja else .nein
  | .kreuzung a b =>
    if nurGelistet a || nurGelistet b then .ja
    else if enthaeltGelistet a || enthaeltGelistet b then .offen
    else .nein

/-- Wer nur gelistete Vorfahren hat, hat eine gelistete Rasse in der Abstammung (Hilfssatz). -/
theorem nurGelistet_enthaelt (a : Abstammung) (h : nurGelistet a = true) : enthaeltGelistet a = true := by
  induction a with
  | rein r => exact h
  | kreuzung a b iha _ =>
    simp only [nurGelistet, Bool.and_eq_true] at h
    simp [enthaeltGelistet, iha h.1]

/-- **Befund (Annahme 2): Nur gelistete Vorfahren ergeben `ja`, für jede Abstammung und jede Tiefe des Stammbaums.** -/
theorem nur_gelistet_ja (a : Abstammung) (h : nurGelistet a = true) : nachVerordnung a = .ja := by
  cases a with
  | rein r => simp [nachVerordnung, show gelistet r = true from h]
  | kreuzung v m =>
    simp only [nurGelistet, Bool.and_eq_true] at h
    simp [nachVerordnung, h.1]

/-- **Befund: Ein reinrassiger Hund ergibt dasselbe, ob er als reinrassig oder als Kreuzung zweier Elternteile seiner Rasse eingegeben
    wird**, für jede Rasse (gelistet: `ja`, sonst `nein`). Mit `nur_gelistet_ja` gilt das für gelistete Rassen in jeder Tiefe. -/
theorem rein_erweitert (r : Rasse) : nachVerordnung (.kreuzung (.rein r) (.rein r)) = nachVerordnung (.rein r) := by
  cases r <;> decide

/-- Beispiel zu `nur_gelistet_ja`: ein reinrassiger Rottweiler mit angegebenen Großeltern, und ein Hund aus American Staffordshire
    Terrier und Pit Bull Terrier über zwei Generationen. -/
example :
    nachVerordnung (.kreuzung (.kreuzung (.rein .rottweiler) (.rein .rottweiler)) (.kreuzung (.rein .rottweiler) (.rein .rottweiler)))
      = .ja ∧
    nachVerordnung (.kreuzung (.kreuzung (.rein .americanStaffordshireTerrier) (.rein .pitBullTerrier))
      (.kreuzung (.rein .americanStaffordshireTerrier) (.rein .pitBullTerrier))) = .ja :=
  ⟨nur_gelistet_ja _ rfl, nur_gelistet_ja _ rfl⟩

/-- **Befund (§ 1 der Verordnung, VGW-001/016/11933/2021): Jede Kreuzung mit einem reinrassigen Elternteil einer der zwölf Rassen
    ist erfasst**, gleich welcher Hund der andere Elternteil ist und ob er Vater oder Mutter ist. -/
theorem kreuzung_mit_gelistetem_ja (r : Rasse) (h : gelistet r = true) (x : Abstammung) :
    nachVerordnung (.kreuzung (.rein r) x) = .ja ∧ nachVerordnung (.kreuzung x (.rein r)) = .ja := by
  simp [nachVerordnung, nurGelistet, h]

/-- **Befund: „nein“ steht genau dann fest, wenn keine gelistete Rasse in der Abstammung vorkommt.** Für jede Abstammung. -/
theorem nein_gdw (a : Abstammung) : nachVerordnung a = .nein ↔ enthaeltGelistet a = false := by
  cases a with
  | rein r => cases hr : gelistet r <;> simp [nachVerordnung, enthaeltGelistet, hr]
  | kreuzung a b =>
    cases ea : enthaeltGelistet a <;> cases eb : enthaeltGelistet b <;>
      cases na : nurGelistet a <;> cases nb : nurGelistet b <;>
      simp_all [nachVerordnung, enthaeltGelistet, nurGelistet_enthaelt]

/-- **Befund: `offen` gibt es nur bei einer späteren Generation mit fremdem Blut.** Ist das Ergebnis `offen`, so ist der Hund eine
    Kreuzung, kein Elternteil hat nur gelistete Vorfahren, und eine gelistete Rasse kommt weiter oben in der Abstammung vor. -/
theorem offen_nur_spaetere_generation (a : Abstammung) (h : nachVerordnung a = .offen) :
    ∃ v m, a = .kreuzung v m ∧ nurGelistet v = false ∧ nurGelistet m = false ∧
      (enthaeltGelistet v || enthaeltGelistet m) = true := by
  cases a with
  | rein r => cases hr : gelistet r <;> simp [nachVerordnung, hr] at h
  | kreuzung v m =>
    refine ⟨v, m, rfl, ?_⟩
    cases hv : nurGelistet v <;> cases hm : nurGelistet m <;>
      cases ev : enthaeltGelistet v <;> cases em : enthaeltGelistet m <;>
      simp_all [nachVerordnung]

/-- Beispiele für jeden Ausgang: reinrassiger Rottweiler `ja`, Labrador (`sonstige`) `nein`, Miniature Bullterrier `nein`, Rottweiler
    mal Labrador `ja`, (Rottweiler mal Labrador) mal Pudel `offen`, Labrador mal Pudel `nein`. -/
theorem nachVerordnung_beispiele :
    nachVerordnung (.rein .rottweiler) = .ja ∧
    nachVerordnung (.rein .sonstige) = .nein ∧
    nachVerordnung (.rein .miniaturBullterrier) = .nein ∧
    nachVerordnung (.kreuzung (.rein .rottweiler) (.rein .sonstige)) = .ja ∧
    nachVerordnung (.kreuzung (.kreuzung (.rein .rottweiler) (.rein .sonstige)) (.rein .sonstige)) = .offen ∧
    nachVerordnung (.kreuzung (.rein .sonstige) (.rein .sonstige)) = .nein := by
  decide

/-- Beispiel zu `kreuzung_mit_gelistetem_ja`: Ein Mischling aus einer Staffordshire-Bullterrier-Mutter und einem Vater, der selbst ein
    Mischling ohne gelistete Rasse ist, ist erfasst. -/
example : nachVerordnung (.kreuzung (.kreuzung (.rein .sonstige) (.rein .sonstige)) (.rein .staffordshireBullterrier)) = .ja :=
  ((kreuzung_mit_gelistetem_ja .staffordshireBullterrier rfl _).2)

/-- Beispiel zu `nein_gdw`: Eine Kreuzung aus einem Hund einer sonstigen Rasse und einem Miniature Bullterrier enthält keine gelistete
    Rasse, also steht `nein` fest. -/
example : nachVerordnung (.kreuzung (.rein .sonstige) (.rein .miniaturBullterrier)) = .nein :=
  (nein_gdw _).2 rfl

/-- Beispiel zu `offen_nur_spaetere_generation`: (Rottweiler mal Labrador) mal Pudel ist eine Kreuzung ohne Elternteil mit nur
    gelisteten Vorfahren, mit Rottweiler bei den Großeltern. -/
example : ∃ v m, Abstammung.kreuzung (.kreuzung (.rein .rottweiler) (.rein .sonstige)) (.rein .sonstige) = .kreuzung v m ∧
    nurGelistet v = false ∧ nurGelistet m = false ∧ (enthaeltGelistet v || enthaeltGelistet m) = true :=
  offen_nur_spaetere_generation _ (by decide)

/-! ## Die Einstufung durch die Behörde (§ 5a Abs 10) -/

/-- § 5a Abs 10: Einstufung eines Hundes als Hund nach Abs 2.
    * `abstammung`: was die Abstammung ergibt (etwa `nachVerordnung`);
    * `anhaltspunkte`: ob die Prüfung des äußeren Erscheinungsbilds „Anhaltspunkte, die die Annahme rechtfertigen“ ergibt (Satz 2,
      Wertung der Behörde);
    * `gutachtenGegenteil`: ob der Halter „durch eine fachtierärztliche Begutachtung nachweist, dass es sich nicht um einen Hund gemäß
      Abs. 2 handelt“ (Tatsache).
    Mit Gutachten: `nein`. Ohne Gutachten: `ja`, wenn die Anhaltspunkte bejaht sind („gilt der Hund als hundeführscheinpflichtiger
    Hund“) oder die Abstammung es ergibt; sonst `nein` nur, wenn beides verneint ist (Kleene-`oder`). Dass ohne Anhaltspunkte die
    Abstammung entscheidet, ist eine Lesart (Satz 2 regelt nur den Fall mit Anhaltspunkten). Ein Gutachten, das einen reinrassig
    gelisteten Hund ausschließt, ist ein widersprüchlicher Sachverhalt; das Modell folgt dann dem Gutachten. -/
def einstufung (abstammung anhaltspunkte : Wertung) (gutachtenGegenteil : Bool) : Wertung :=
  if gutachtenGegenteil then .nein else Wertung.oder anhaltspunkte abstammung

/-- **Befund (§ 5a Abs 10 Satz 2, VGW-001/004/4420/2018):** Ergibt das Erscheinungsbild Anhaltspunkte und legt der Halter kein
    Gutachten vor, gilt der Hund als hundeführscheinpflichtig, für jede Abstammung. (ausgewiesen: entfaltet die Definition) -/
theorem anhaltspunkte_ohne_gutachten (abstammung : Wertung) : einstufung abstammung .ja false = .ja := by
  cases abstammung <;> rfl

/-- **Befund (§ 5a Abs 10 Satz 2, letzter Halbsatz):** Ein fachtierärztliches Gutachten, das den Abs-2-Hund ausschließt, entscheidet,
    für jede Abstammung und jedes Erscheinungsbild. (ausgewiesen: entfaltet die Definition) -/
theorem gutachten_entscheidet (abstammung anhaltspunkte : Wertung) : einstufung abstammung anhaltspunkte true = .nein := rfl

/-- (ausgewiesen: rechnet die Definition an einem Fall aus) **Anwendung von § 5a Abs 10 auf den Sachverhalt von VGW-001/004/4420/2018:** Das Erscheinungsbild geht der Abstammung
    vor, wenn die Behörde Anhaltspunkte bejaht. Ein Hund ohne gelistete Rasse in der Abstammung (etwa ein reinrassiger Hund einer anderen
    Rasse, wie der Beschwerdeführer dort behauptete) gilt bei Anhaltspunkten ohne Gutachten als hundeführscheinpflichtig; mit Gutachten nicht. -/
theorem erscheinungsbild_vor_abstammung :
    nachVerordnung (.rein .sonstige) = .nein ∧
    einstufung (nachVerordnung (.rein .sonstige)) .ja false = .ja ∧
    einstufung (nachVerordnung (.rein .sonstige)) .ja true = .nein := by
  decide

/-- Ohne Anhaltspunkte und ohne Gutachten entscheidet die Abstammung (Annahme 4, Lesart), für jede Abstammung. -/
theorem ohne_anhaltspunkte_abstammung (abstammung : Wertung) : einstufung abstammung .nein false = abstammung := by
  cases abstammung <;> rfl

/-- Gegenlesart zu Annahme 4: Nach Abs 10 Satz 1 ist die Frage „nach dem äußeren Erscheinungsbild“ zu prüfen; danach würde eine
    Abstammung ohne Anhaltspunkte nicht für sich allein binden. -/
def einstufungGegenlesart (abstammung anhaltspunkte : Wertung) (gutachtenGegenteil : Bool) : Wertung :=
  if gutachtenGegenteil then .nein
  else match anhaltspunkte with
    | .nein => if abstammung = .nein then .nein else .offen
    | .offen => .offen
    | .ja => einstufung abstammung .ja false

/-- Der Unterschied der Lesarten: gelistete Abstammung, Anhaltspunkte verneint, kein Gutachten. -/
theorem einstufung_lesarten :
    einstufung .ja .nein false = .ja ∧ einstufungGegenlesart .ja .nein false = .offen := by
  decide

/-- Auch die Gegenlesart ist monoton: Wer eine offene Wertung entscheidet, ändert kein feststehendes Ergebnis. -/
theorem einstufungGegenlesart_monoton (g : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun p : Wertung × Wertung => einstufungGegenlesart p.1 p.2 g) := by
  have key : ∀ x y x' y' : Wertung, (x = .offen ∨ x = x') → (y = .offen ∨ y = y') →
      einstufungGegenlesart x y g = .offen ∨ einstufungGegenlesart x y g = einstufungGegenlesart x' y' g := by
    intro x y x' y' hx hy
    cases g <;> cases x <;> cases y <;> cases x' <;> cases y' <;>
      simp_all [einstufungGegenlesart, einstufung, Wertung.oder]
  intro a a' h
  exact key a.1 a.2 a'.1 a'.2 h.1 h.2

/-- **Satz (Monotonie):** Bei festem Gutachten ist die Einstufung monoton in den beiden Wertungen (Abstammung, Anhaltspunkte):
    Wer eine offene Wertung entscheidet, ändert kein schon feststehendes Ergebnis. -/
theorem einstufung_monoton (g : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun p : Wertung × Wertung => einstufung p.1 p.2 g) := by
  intro a a' h
  cases g
  · exact Grundlagen.WertungSchnittstelle.oder_monoton (a.2, a.1) (a'.2, a'.1) ⟨h.2, h.1⟩
  · exact Wertung.verfeinert_refl _

/-- Beispiel zu `einstufung_monoton`: Bei offenen Anhaltspunkten und einer Rottweiler-Kreuzung steht `ja` schon fest; ein späteres
    `nein` zu den Anhaltspunkten ändert das nicht. Bei offener Abstammung (spätere Generation) und offenen Anhaltspunkten bleibt die
    Einstufung offen. -/
example :
    einstufung (nachVerordnung (.kreuzung (.rein .rottweiler) (.rein .sonstige))) .offen false = .ja ∧
    einstufung (nachVerordnung (.kreuzung (.rein .rottweiler) (.rein .sonstige))) .nein false = .ja ∧
    einstufung (nachVerordnung (.kreuzung (.kreuzung (.rein .rottweiler) (.rein .sonstige)) (.rein .sonstige))) .offen false
      = .offen := by
  decide

/-! ## Anschluss an `Hundefuehrschein.pflichtig` -/

/-- Steht fest, dass der Hund ein Hund nach Abs 2 ist? `false` heißt „nicht festgestellt“ (auch bei `offen`), nicht „kein Hund nach
    Abs 2“. Für den Parameter `inVerordnung` von `Hundefuehrschein.pflichtig`. -/
def nachAbs2Festgestellt (w : Wertung) : Bool :=
  match w with
  | .ja => true
  | _ => false

/-- Beispiel (Anschluss an § 5a Abs 1): Ein acht Monate alter Rottweiler-Mischling ist hundeführscheinpflichtig; ein acht Monate alter
    Miniature Bullterrier nicht festgestellt; ein fünf Monate alter Rottweiler (noch) nicht. -/
example :
    Hundefuehrschein.pflichtig
      (nachAbs2Festgestellt (einstufung (nachVerordnung (.kreuzung (.rein .rottweiler) (.rein .sonstige))) .nein false)) 8 false
      = true ∧
    Hundefuehrschein.pflichtig
      (nachAbs2Festgestellt (einstufung (nachVerordnung (.rein .miniaturBullterrier)) .nein false)) 8 false = false ∧
    Hundefuehrschein.pflichtig
      (nachAbs2Festgestellt (einstufung (nachVerordnung (.rein .rottweiler)) .nein false)) 5 false = false := by
  decide

/-- Die Gegenlesart in ihren Fällen: Gutachten, keine Abstammung und keine Anhaltspunkte, bejahte und offene Anhaltspunkte. -/
example :
    einstufungGegenlesart .ja .ja true = .nein ∧ einstufungGegenlesart .nein .nein false = .nein ∧
    einstufungGegenlesart .nein .ja false = .ja ∧ einstufungGegenlesart .ja .offen false = .offen := by
  decide

end AustrianLawLean.WrTHG.Pflichthunde
