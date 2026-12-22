import AustrianLawLean.PHG.Haftung

/-!
# Fall 4.12: Der E-Bike-Akku und die abgebrannte Garage

## Sachverhalt

Nora, Angestellte, kauft im Mai bei einem Fahrradhändler in Linz ein E-Bike um 3 000 Euro. Das Rad trägt
die Marke des Händlers und wurde von einem Hersteller in Asien erzeugt, den Nora nicht kennt. Im Winter
lässt sie den Akku in ihrer Garage laden, die ihr gehört. Der Akku hat einen Zellfehler (die erwartbare
Sicherheit wäre Stufe 5, geboten hat er Stufe 2), überhitzt und setzt die Garage in Brand. Der Akku (800
Euro) ist zerstört, die Garage und ein darin stehender Rasenmäher sind beschädigt: Schaden 20 000 Euro. Nora
hatte das Ladegerät zuvor einmal an einem Verlängerungskabel betrieben; ein Gutachten schreibt dem ein
Viertel der Schadensursache zu. Das Rad wurde am 4. Mai 2026 in den Verkehr gebracht; der Schaden entsteht am 15. Jänner 2027.
Der Händler sagt: „Ich bin nicht schuld, der Akku war ab Werk fehlerhaft.“ Der Hersteller hat nach den
Prüfprotokollen sorgfältig produziert, der Fehler war ein Ausreißer.

Wer haftet? Auf wie viel? Und was ändert sich, wenn der Händler nur fremde Ware verkauft und den Hersteller
nennt, wenn die Garage einem Tischler gehört, wenn der Fehler nach dem Stand der Technik nicht erkennbar
war, wenn Nora erst nach elf Jahren klagt, und was gilt für den Akku selbst?

## Was der Fall zeigt

Er stellt die verschuldensunabhängige Produkthaftung (`PHG/Haftung`) der Verschuldenshaftung nach ABGB
(`ABGB/Schadenersatz`) und der Gewährleistung (`FAGG/Verbraucherkauf`) gegenüber.
* **Der Händler haftet hier wie ein Hersteller:** Weil das Rad seine Marke trägt, ist er Quasi-Hersteller
  (§ 3 PHG) und haftet auch dann, wenn er den wahren Hersteller kennt und nennt (`haendler_eigenmarke`).
  Bei fremder Ware haftet er nur nachrangig (§ 1 Abs 2 PHG).
* **Ohne Verschulden und ohne Sorgfaltsbeweis:** Die Haftung dem Grunde nach hängt nicht davon ab, ob den
  Hersteller ein Verschulden trifft; ein Ausreißer genügt (RS0114120). Nach § 1295 ABGB gäbe es bei
  fehlendem Verschulden keinen Anspruch (`akku_phg_gegen_abgb`).
* **Selbstbehalt und Mitverschulden:** Vom Sachschaden von 20 000 Euro sind 500 Euro Selbstbehalt
  abzuziehen (§ 2 Z 2 PHG); von den verbleibenden 19 500 Euro trägt Nora wegen des Mitverschuldens ein
  Viertel (§ 11 PHG mit § 1304 ABGB). Sie bekommt 14 625 Euro (`akku_ersatz`).
* **Der Akku selbst ist kein Fall für das PHG:** Der Schaden am fehlerhaften Produkt ist kein Sachschaden
  (RS0111170); dafür bleiben Gewährleistung (24 Monate ab Übergabe) und das ABGB (`akku_selbst`).
* **Drei Wege aus der Haftung:** Der Nachweis, dass der Fehler nach dem höchsten Stand von Wissenschaft und
  Technik nicht erkennbar war (§ 8 Z 2, RS0126150) oder auf eine zwingende Vorschrift zurückgeht (§ 8 Z 1,
  RS0135248), schließt die Haftung aus; Fehlen des Verschuldens tut es nicht (`akku_ausschluesse`). Für
  Sachschäden eines Unternehmers an betrieblich genutzten Sachen gibt es nichts (`tischler`).
* **Zehn Jahre:** Entsteht der Schaden erst 2037 und klagt Nora mehr als elf Jahre nach dem Inverkehrbringen, ist der Anspruch erloschen, der ABGB-Anspruch kann noch bestehen
  (`akku_elf_jahre`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht im importierten Modul:
Produkthaftungsgesetz §§ 1 (`NOR12036589`), 2 (`NOR40022050`), 3 (`NOR12034520`), 5 (`NOR12034522`), 8
(`NOR12041226`), 11 (`NOR12034528`), 13 (`NOR12036592`), 15 (`NOR12036593`); ABGB §§ 1295, 1304, 1489
(`ABGB/Schadenersatz`); VGG § 10 (`FAGG/Verbraucherkauf`).

## Nicht modelliert

* Ob der Akku „fehlerhaft“ ist (hier mit Sicherheitsstufen angenommen), die Höhe des Mitverschuldens (ein
  Viertel ist Annahme des Gutachtens), die Reihenfolge von Selbstbehalt und Mitverschulden (Modellannahme),
  Verschulden des Herstellers oder Händlers nach ABGB und die Haftung aus dem Kaufvertrag (§ 1298 ABGB).
* Die Einzelheiten der Gewährleistung (Verbesserung, Austausch, Preisminderung) und das Gutachten.
* Ob der Händler den Rückgriff gegen den Hersteller tatsächlich durchsetzen kann (§ 12 PHG: modelliert nur
  die Voraussetzung `rueckgriffGegenHersteller`) und die Deckungsvorsorge (§ 16 PHG).
* Dass die Neufassung der EU-Produkthaftungsrichtlinie (2024/2853) im RIS noch nicht umgesetzt ist, ändert
  für Noras Fall nichts; sie ist hier nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.12: Der E-Bike-Akku und die abgebrannte Garage (PHG, ABGB, VGG) | `akku_phg_gegen_abgb`, `akku_ersatz`, `akku_elf_jahre`

namespace AustrianLawLean.Faelle.Akkubrand

open PHG.Haftung

/-- Noras Fall: Rasenmäher und Garage 20 000 Euro (2 000 000 Cent), Privatperson, Schaden im Verkehr durch
    einen Fehler, kein Haftungsausschluss nachgewiesen. -/
def nora : Sachverhalt := akkuBrand

/-- Teil 1: Der Händler mit Eigenmarke ist Quasi-Hersteller und haftet, auch wenn er den Hersteller
    nennt. Bei fremder Ware (kein Zeichen, kein Import) haftet er nicht, wenn er den Hersteller nennt
    (oder dieser feststellbar ist), wohl aber, wenn er niemanden nennt und der Hersteller unbekannt
    bleibt. -/
theorem haendler_eigenmarke :
    rolleVon true false true false = .quasiHersteller ∧
    haftetAls (rolleVon true false true false) true true = true ∧
    haftetAls (rolleVon true false false false) true true = false ∧
    haftetAls (rolleVon true false false false) false false = true := by
  decide

/-- Teil 2: Ersatz dem Grunde nach 19 500 Euro (Sachschaden minus 500 Euro Selbstbehalt), unabhängig
    davon, ob den Hersteller ein Verschulden trifft; § 1295 ABGB gäbe ohne Verschulden nichts. -/
theorem akku_phg_gegen_abgb :
    fehlerhaft 5 2 = true ∧ pruefe nora = .haftet 1950000 ∧
    abgbAnspruch .keines = ABGB.Schadenersatz.Ergebnis.keinVerschulden ∧
    abgbAnspruch .leicht = ABGB.Schadenersatz.Ergebnis.ersatzpflichtig := by
  decide

/-- Teil 3: Mit einem Viertel Mitverschulden bekommt Nora 14 625 Euro (1 462 500 Cent). -/
theorem akku_ersatz : ersatzFuer nora (some (1, 4)) = 1462500 := by decide

/-- Teil 4: Für den Akku selbst (800 Euro) gibt das PHG nichts, die Gewährleistung läuft im
    Verbraucherkauf 24 Monate (ab Übergabe), die äußerste Grenze des PHG liegt bei zehn Jahren (kein
    Vergleich gleichartiger Fristen: das Erlöschen ist nur eine Obergrenze neben der Verjährung). -/
theorem akku_selbst :
    pruefe { nora with art := .schadenAmProduktSelbst, schadenCent := 80000 }
      = .schadenartNichtErfasst ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    24 < 12 * erloeschensfristJahre := by
  decide

/-- Teil 5: Ausschlüsse nach § 8: Gelingt der Nachweis, dass der Fehler nach dem Stand der Technik nicht
    erkennbar war, oder dass er auf eine zwingende Vorschrift zurückgeht, haftet der Hersteller nicht.
    Der bloße Hinweis auf sorgfältige Produktion ändert nichts. Wurde das Rad nicht in den Verkehr
    gebracht (§ 6, Beweislast beim Hersteller nach § 7 Abs 1), besteht ebenfalls keine Haftung. -/
theorem akku_ausschluesse :
    pruefe { nora with nachweisStandDerWissenschaft := true } = .ausgeschlossen .standDerWissenschaft ∧
    pruefe { nora with nachweisRechtsvorschrift := true } = .ausgeschlossen .rechtsvorschrift ∧
    pruefe { nora with imVerkehr := false } = .nichtInVerkehrGebracht ∧
    pruefe nora = .haftet 1950000 := by
  decide

/-- Teil 6: Gehörte die Garage einem Tischler, der sie überwiegend im Betrieb nutzt, gäbe es für den
    Sachschaden nichts. Bei einem Körperschaden (Nora selbst wäre verletzt worden) gälte kein
    Selbstbehalt. -/
theorem tischler :
    pruefe { nora with unternehmerImUnternehmen := true } = .haftet 0 ∧
    pruefe { nora with art := .koerperverletzung } = .haftet 2000000 := by
  decide

/-- Teil 7: Das Rad kam am 4. Mai 2026 in den Verkehr, der Schaden trat am 15. Jänner 2027 ein: Die Klage am 17. Jänner 2028 ist möglich.
    Tritt der Schaden erst am 16. März 2037 ein und klagt Nora am 10. September 2037, ist der PHG-Anspruch erloschen; die Frist des § 1489 ABGB
    wäre noch nicht abgelaufen. -/
theorem akku_elf_jahre :
    let k := Grundlagen.Fristende.argKalender .offen
    klagbar k ⟨2026, 5, 4⟩ (schadenAm ⟨2026, 5, 4⟩ ⟨2027, 1, 15⟩) ⟨2028, 1, 17⟩ false = .ja ∧
    klagbar k ⟨2026, 5, 4⟩ (schadenAm ⟨2026, 5, 4⟩ ⟨2037, 3, 16⟩) ⟨2037, 9, 10⟩ false = .nein ∧
    ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k (schadenAm ⟨2026, 5, 4⟩ ⟨2037, 3, 16⟩) ⟨2037, 9, 10⟩ false = .ja := by
  decide +kernel

/-- Teil 8: Hat der Händler Nora ersetzt und den Fehler nicht selbst verursacht, kann er vom Hersteller
    Rückersatz verlangen (§ 12 Abs 1 PHG). -/
theorem haendler_rueckgriff : rueckgriffGegenHersteller true false = true := by decide

end AustrianLawLean.Faelle.Akkubrand
