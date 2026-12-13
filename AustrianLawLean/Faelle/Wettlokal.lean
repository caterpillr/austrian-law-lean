import AustrianLawLean.WrWettG.Bewilligung
import AustrianLawLean.WrWettG.Spielerschutz

/-!
# Fall 6.24: Ein Wettlokal-Netz in Wien: Bankgarantie, Bewilligung, Zuverlässigkeit und Kundschaft (fiktiver Fall)

**Dieser Fall ist erfunden.** Unternehmen, Personen und Zahlen sind angenommen; es gibt keine Aktenzahl und keinen Bescheid dazu. Er zeigt nur,
wie `WrWettG.Bewilligung` (§§ 6, 11, 12 Wiener Wettengesetz) und `WrWettG.Spielerschutz` (§§ 19, 21d, 25) an einem Sachverhalt zusammenspielen.

## Sachverhalt

Eine Gesellschaft möchte am 13. Dezember 2026 in Wien eine Bewilligung als Buchmacherin und, für die Terminals, als Vermittlerin für 52 Betriebsstätten beantragen; in zwei davon sollen
zusammen vier Wettterminals stehen. Sie beantragt zehn Jahre und legt eine Bankgarantie über 150 000 Euro vor, die fünf Jahre gilt. Der
Geschäftsführer, Person B, wurde im Jänner 2024 von der Finanzstrafbehörde wegen Schmuggels rechtskräftig zu einer Geldstrafe von 900 Euro bestraft.
Später wollen drei Kunden wetten: Person C (geboren am 20. Mai 2008), Person D (geboren am 14. Dezember 2008) und Person E, die sich vor
einem Jahr selbst sperren ließ. Person C setzt in kurzer Folge zweimal je 600 Euro.

Reicht die Bankgarantie? Wie lange dauert die erste Bewilligung? Ist Person B zuverlässig? Wer darf wetten? Löst Person C eine Sorgfaltspflicht aus?
Ist eine Handicapwette während des Spiels erlaubt?

## Was der Fall zeigt

* **Tätigkeitsart (`terminals_brauchen_vermittler`):** Der Betrieb von Wettterminals ist die Tätigkeit als Vermittlerin; eine Bewilligung allein als Buchmacherin deckt ihn nicht.
* **Bankgarantie (`bankgarantie_reicht_nicht`):** Bei 52 Betriebsstätten sind 125 000 Euro Grundbetrag fällig (ab fünfzig Betriebsstätten),
  dazu 10 000 Euro je Terminal, hier 40 000 Euro: 165 000 Euro. 150 000 Euro reichen nicht, 165 000 Euro genügen.
* **Dauer (`erste_bewilligung_dauer`):** Beantragt sind 120 Monate; erstmals höchstens 36, die Bankgarantie gilt 60 Monate: erteilt werden 36 Monate.
* **Zuverlässigkeit (`geschaeftsfuehrer_unzuverlaessig`):** Eine Geldstrafe über 800 Euro wegen Schmuggels, weniger als fünf Jahre her, ist ein
  Versagungsgrund des § 11 Abs 2 lit b; die Zuverlässigkeit ist `nein`, auch wenn die allgemeine Wertung des Abs 1 offen ist. Ohne diese Strafe bliebe
  sie offen (`ohne_strafe_offen`).
* **Wer wetten darf (`kunden`):** Person C ist am Beginn ihres 18. Geburtstags volljährig (20. Mai 2026), Person D erst ab 14. Dezember 2026
  (am Stichtag, dem 13. Dezember, noch nicht), Person E ist gesperrt, die Sperre kann frühestens nach Ablauf von zwei Jahren aufgehoben werden.
* **Sorgfaltspflicht (`sorgfaltspflicht_c`):** Zweimal 600 Euro sind je für sich unter 1 000 Euro, zusammen 1 200 Euro; ob sie „zeitnah“ sind, ist eine
  Wertung. Hier angenommen: ja.
* **Livewette (`handicap_verboten`):** Eine Handicapwette während eines laufenden Spiels ist nach der Rechtsprechung des VwGH keine zulässige Livewette.

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026. Der Wortlaut steht in den importierten Modulen: Wiener Wettengesetz §§ 6, 11, 12, 19, 21d, 25.

## Nicht modelliert

* Eignung der Betriebsstätten (§ 5), Wettreglement (§ 15), alle übrigen Voraussetzungen des § 4, die Prüfung der Nachweise nach § 11 Abs 4, das Verfahren und die
  Entscheidung der Behörde, die Zuordnung der Wette zu einem Gegenstand der Livewetten.
* Kein Praxisfall: Sachverhalt und Zahlen sind erfunden. Die Entscheidungen des VwGH stehen in den Köpfen der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Wettlokal

open WrWettG.Bewilligung
open WrWettG.Spielerschutz
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Reicht für die vier Wettterminals eine Bewilligung allein als Buchmacherin? **Antwort:** Nein, der Betrieb von Wettterminals ist die Tätigkeit als Vermittlerin (VwGH Ra 2020/02/0092); die Bewilligung muss auch diese Art umfassen. -/
theorem terminals_brauchen_vermittler :
    darfAusueben [.buchmacher] terminalbetrieb = false ∧ darfAusueben [.buchmacher, .vermittler] terminalbetrieb = true := by
  decide

/-- **Frage:** Reicht eine Bankgarantie von 150 000 Euro für 52 Betriebsstätten mit vier Wettterminals? **Antwort:** Nein, mindestens 165 000 Euro (125 000 Euro Grundbetrag ab fünfzig Betriebsstätten und 4 mal 10 000 Euro); 165 000 Euro genügen. -/
theorem bankgarantie_reicht_nicht :
    bankgarantieMindestCent 52 4 = 16500000 ∧ bonitaetAusreichend 52 4 15000000 = false ∧
    bonitaetAusreichend 52 4 16500000 = true := by
  decide

/-- **Frage:** Wie lange dauert die erste Bewilligung, wenn zehn Jahre beantragt sind und die Bankgarantie fünf Jahre gilt? **Antwort:** 36 Monate, die Höchstdauer bei der erstmaligen Erteilung; kürzer würde die Bankgarantie nur, wenn sie weniger als drei Jahre gälte. -/
theorem erste_bewilligung_dauer :
    bewilligungsdauerMonate 120 true 60 = 36 ∧ bewilligungsdauerMonate 120 true 24 = 24 := by
  decide

/-- Person B: Geldstrafe von 900 Euro wegen Schmuggels, rechtskräftig im Jänner 2024. -/
def personB : Lage :=
  { muster with
    finanzstrafen := [{ einschlaegig := true, geldstrafeCent := 90000, nebenFreiheitsstrafe := false, bestraft := ⟨2024, 1, 15⟩ }] }

/-- **Frage:** Ist Person B als Geschäftsführer zuverlässig? **Antwort:** Nein, nach § 11 Abs 2 lit b ist sie es nicht (Geldstrafe über 800 Euro, noch keine fünf Jahre); die offene Wertung des Abs 1 ändert daran nichts. -/
theorem geschaeftsfuehrer_unzuverlaessig : zuverlaessig personB = .nein := by decide

/-- **Frage:** Wäre Person B ohne diese Strafe zuverlässig? **Antwort:** Offen: Das Modell entscheidet die Wertung nach Abs 1 („Gewähr voller Vertrauenswürdigkeit“) nicht. -/
theorem ohne_strafe_offen : zuverlaessig muster = .offen := by decide

/-- **Frage:** Wer von Person C, D und E darf am 13. Dezember 2026 wetten? **Antwort:** Person C ja (volljährig seit 20. Mai 2026), Person D nein (erst ab 14. Dezember 2026 volljährig), Person E nein (gesperrt). -/
theorem kunden :
    teilnahme ⟨2008, 5, 20⟩ ⟨2026, 12, 13⟩ false = .zulaessig ∧
    teilnahme ⟨2008, 12, 14⟩ ⟨2026, 12, 13⟩ false = .minderjaehrig ∧
    teilnahme ⟨1990, 1, 1⟩ ⟨2026, 12, 13⟩ true = .selbstgesperrt ∧
    aufhebungMoeglich ⟨2025, 12, 13⟩ ⟨2026, 12, 13⟩ = false := by
  decide

/-- **Frage:** Löst Person C mit zweimal 600 Euro in kurzer Folge die Sorgfaltspflichten aus? **Antwort:** Ja, wenn die Einsätze „zeitnah hintereinander“ liegen (hier angenommen, `ja`): 1 200 Euro sind mehr als 1 000 Euro. Bei einem einzigen Einsatz von 600 Euro nicht. -/
theorem sorgfaltspflicht_c :
    sorgfaltspflicht schwelleEinsatzCent [60000, 60000] .ja = .ja ∧
    sorgfaltspflicht schwelleEinsatzCent [60000] .ja = .nein := by
  decide

/-- **Frage:** Darf Person C während des Spiels auf ein Handicap wetten? **Antwort:** Nein, eine Handicapwette ist keine zulässige Livewette; auf das Endergebnis darf sie wetten. -/
theorem handicap_verboten : Livewette.handicap.zulaessig = false ∧ Livewette.endergebnis.zulaessig = true := by
  decide

end AustrianLawLean.Faelle.Wettlokal
