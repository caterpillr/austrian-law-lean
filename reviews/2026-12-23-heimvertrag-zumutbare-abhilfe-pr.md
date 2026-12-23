# Review: § 27i Abs 1 Z 3 KSchG, alle zumutbaren Maßnahmen zur Abhilfe (Gegenprüfung)

Geprüft gegen NOR40050349, OGH 7 Ob 102/16z (Volltext), ErläutRV 202 BlgNR XXII. GP und AB 377 BlgNR XXII. GP.
Keine RIS-Abfragen, nicht gebaut. Die Angabe zur Zahl der Rechtssätze zu § 27i ist daher nicht nachgeprüft.

## In Ordnung

- Die Zitate aus OGH (C.II.6, 7.3), ErläutRV und Justizausschuss sind wortgetreu, auch die Fehlbezeichnung
  ‚Abs. 2 Z 3‘ ist richtig vermerkt.
- `grundLiegtVorW` entspricht den Quellen: Ermahnung, alle zumutbaren Maßnahmen, keine Pflegezusage,
  Unzumutbarkeit. Der Fall ohne ergriffene Maßnahme bleibt als Lesart offen.
- Die drei Fragen beginnen mit Nein, Offen, Nein, und die Lean-Sätze tragen diese Antworten. Keine leeren
  Hypothesen gefunden.

## Klasse 1

Keine Funde.

## Klasse 2: Widerspruch zwischen Prosa und Code

1. `AustrianLawLean/KSchG/Heimvertrag.lean`, `Ergebnis.wichtigerGrundOffen`: Der Docstring ist veraltet. Er sagt,
   bei diesem Ausgang stünden die ‚Tatsachen der Z 3 (ordnungsgemäße Ermahnung, ergriffene Abhilfe)‘ fest, offen
   sei nur `unzumutbar` (oder `gleichwertig`). Gegenbeispiel: `ohne_zumutbare_massnahme_lesarten` liefert den Ausgang
   mit `abhilfeErgriffen = false`; offen sein können auch `alleZumutbarenErgriffen`, `ohneMassnahmeGenuegt`
   und `ohnePflegezusage`.

## Klasse 3: überzogen oder unvollständig

2. Ebenda, `ohne_zumutbare_massnahme_lesarten`: Der Beweis ist `⟨rfl, rfl, rfl⟩`, der Satz entfaltet nur die
   Definition. Er steht trotzdem als Schlüsselsatz in der Zeile `-- Modultabelle:` (damit in `site/module.md`), in
   den Befunden und in den Spannungen, ohne im Docstring als ausgewiesen gekennzeichnet zu sein. AGENTS.md
   schließt das aus. Vorschlag: in der Modultabelle `unterlassene_massnahme_kein_grund` oder einen Satz mit Gehalt
   nennen und den `rfl`-Satz als ausgewiesen kennzeichnen.
3. `AustrianLawLean/Fragen/Pflege.lean`, `frage_stoerung_pflegezusage`: Die Frage lautet ‚wegen dieses Verhaltens‘,
   nennt aber kein Verhalten (die schwere Störung fehlt). Die Antwort ‚Nein‘ gilt nur für den Grund der Z 3;
   eine Kündigung etwa nach Z 2 oder Z 4 bleibt möglich. Beides in Frage und Antwort sagen.

## Klasse 4: kleinere Unschärfen

4. `Heimvertrag.lean`, `## Nicht modelliert`: ‚nach dem Justizausschuss (AB 377, zu Z 4) sollen die neuen
   Bestimmungen auf sie anzuwenden sein …‘. Der Satz steht in der Begründung des Abänderungsantrags
   (Abg. Fekter und Rosenkranz), die der Bericht wiedergibt, nicht in einer Feststellung des Ausschusses.
   Die eigene Feststellung zu § 41a Abs 17 sagt etwas anderes (Anpassung der Altverträge in angemessener Frist).
5. Ebenda, `pruefeKuendigung`: Der Docstring begründet `keinWichtigerGrund` trotz offener Wertung nur damit,
   dass ‚eine Tatsache fehlt‘. Es genügt jetzt auch eine verneinte Wertung
   (etwa `alleZumutbarenErgriffen = nein`).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Klasse 2) | Docstring von `Ergebnis.wichtigerGrundOffen` nennt alle Wertungen, die offen sein können. |
| 2 (Klasse 3) | `ohne_zumutbare_massnahme_lesarten` ist als ausgewiesen gekennzeichnet; die Modultabelle nennt `unterlassene_massnahme_kein_grund`. |
| 3 (Klasse 3) | `frage_stoerung_pflegezusage`: Störung in der Frage genannt, Antwort auf Z 3 begrenzt. |
| 4 (Klasse 4) | „Nicht modelliert“ gibt nun den Wortlaut des § 41a Abs 17 nach dem beschlossenen Gesetzestext und die Feststellung des Justizausschusses wieder. |
| 5 (Klasse 4) | Docstring von `pruefeKuendigung` nennt auch die verneinte Wertung. |
