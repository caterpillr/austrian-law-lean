# Zweites Review: KA-AZG und BäckAG, Ausbau

**K1: 0 · K2: 2 · K3: 3 · K4: 3**

Geprüft am Gesetzestext (Fassung 29. 12. 2026): `KAAZG/Ausnahmen.lean`, `BaeckAG/Verwaltung.lean`, die Fragen und die geänderten Modulköpfe. Die Fragen wurden vor dem Lesen des Modells beantwortet. Die im ersten Review als erledigt geführten Funde stehen im Code. Die drei Beispiele zu K2-1, K3-1 und K3-2 wurden ausgewertet. Die Rechtssatz-Zitate wurden nicht erneut abgeglichen. Inoffiziell, keine Rechtsauskunft.

## K2

**K2-1 `BaeckAG.freizeitRechtzeitig`: Wer vor einer kurzfristigen Vereinbarung geltend macht, ist „zu spät“.**
§ 15 Abs 2: „bei Vereinbarung …, spätestens jedoch zwei Tage vorher, bei späterer Vereinbarung sofort“.
Eingabe: vereinbart 9. 1. 2027, geltend gemacht 8. 1., Einsatz 10. 1. Ergebnis `.nein`. Der Zweig mit früher Vereinbarung gibt für `geltend ≤ vereinbart` dagegen `.ja`.
Kleinste Korrektur: im späten Zweig `Wertung.ofBool (Datum.le geltend vereinbart)` und ein Beispiel dazu.

**K2-2 `KAAZG.heranziehungSperre`: Eine Voraussetzung des Verbots fehlt.**
§ 5 Abs 2: „Dienstnehmer/innen dürfen **außerhalb der festgelegten Arbeitszeiteinteilung** zu Überstundenarbeit nur herangezogen werden, wenn …“.
Eingabe: eingeteilte Überstunde, Interessen stehen entgegen: `heranziehungSperre false .ja = some .nein`, obwohl Abs 2 diesen Fall nicht regelt.
Kleinste Korrektur: Eingabe `ausserhalbEinteilung : Bool`; bei `false` `none`.

## K3

**K3-1 `KAAZG.anzeigeHoechstfrist`: Das Fenster des Frühjahrs 2020 prüft nur das Fristende.**
Das Modell hält eine Unterbrechung nach den COVID-19-Gesetzen für möglich und antwortet dann `offen`. Eingabe: Beginn 27. 4. 2020, Anzeige 5. 5. 2020. Die Frist lief vom 28. bis 30. 4. im Unterbrechungszeitraum, ihr rechnerisches Ende liegt aber am 1. 5. Ergebnis `some .nein`; bei einem Neubeginn am 1. 5. wäre die Anzeige rechtzeitig.
Kleinste Korrektur: `Datum.le ⟨2020, 3, 22⟩ ende && Datum.le beginn ⟨2020, 4, 30⟩`.

**K3-2 `BaeckAG.urlaubstagAngekuendigt`: Übergang 2019 gibt ein sicheres `ja` zu weit.**
§ 22b Abs 2: „Binnen drei Monaten nach Inkrafttreten … einen Zeitpunkt für den Urlaubsantritt wählen … frühestmöglich, spätestens aber zwei Wochen vor diesem Zeitpunkt“.
„frühestmöglich“ ist weder Eingabe noch genannte Annahme. Offen ist auch, ob die drei Monate für die Wahl oder für den gewählten Tag gelten: Bekanntgabe 20. 6. 2019 für den 10. 7. 2019 ergibt `.ja`.
Kleinste Korrektur: im Übergang `.ja` nur bei `urlaubstag` bis 22. 6. 2019, sonst `.offen`; „frühestmöglich“ als Annahme in den Docstring.

**K3-3 `KAAZG.wochenschnittVerlaengerbar`, `KAAZG.ausnahmeVereinbar`: Voraussetzungen fehlen.**
§ 11b Abs 1: Die Zustimmung „darf nicht im Zusammenhang mit der Begründung des Dienstverhältnisses stehen“ und kann widerrufen werden. `wochenschnittVerlaengerbar .ja true = .ja` auch für eine bei der Einstellung unterschriebene oder wirksam widerrufene Zustimmung. § 8 Abs 3 erlaubt nur „vorübergehende Ausnahmen“; `ausnahmeVereinbar true .ja .ja .ja = .ja` auch für eine unbefristete.
Kleinste Korrektur: im Docstring als Annahme nennen (wirksame, nicht widerrufene Zustimmung, mit Verweis auf `zustimmungWirksam` und `widerrufWirksam`; befristete Ausnahme) oder als Eingaben führen.

## K4

**K4-1 `BaeckAG/Verwaltung.lean`, `## Rechtsprechung`:** „Keiner entscheidet eine der Lesarten unten“ steht zu 36 und 5 Treffern; von den 36 wurden beim Paket nur 10 gelesen. Vorschlag: „Von den gelesenen (10 von 36 und 5) entscheidet keiner …“.

**K4-2 Fragen:** Auf „Wie oft haben Sie Anspruch …?“ und „Was droht dem Dienstgeber …?“ beginnt die Antwort mit „Ja“. Vorschlag: „Jedes Jahr“ und „Eine Geldstrafe von …“. Zur ersten Frage: Eine Betriebsvereinbarung ändert die Überstundengrenze nur, wo mangels kollektivvertragsfähiger Körperschaft kein Kollektivvertrag möglich ist (§ 5 Abs 1 Satz 2).

**K4-3 `KAAZG.strafe_unabhaengig_von_der_ziffer`:** Beweis durch `rfl`, im Docstring nicht als bloße Entfaltung der Definition ausgewiesen.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 | Im späten Zweig gilt jetzt „bis zum Tag der Vereinbarung“; Beispiel für die Geltendmachung vorher ergänzt. |
| K2-2 | Neue Eingabe `ausserhalbEinteilung`; bei eingeteilter Überstunde `none`. Beispiele angepasst. |
| K3-1 | Das Fenster 2020 prüft jetzt Beginn und Ende der Frist; Beispiel mit Beginn 27. 4. 2020. |
| K3-2 | Übergang 2019: sicheres `ja` nur für Urlaubstage bis 22. 6. 2019; „frühestmöglich“ als Annahme im Docstring; Beispiel ergänzt. |
| K3-3 | Beide Annahmen (wirksame, nicht widerrufene Zustimmung; befristete Ausnahme) im Docstring genannt. |
| K4-1 | Aussage auf die gelesenen Treffer beschränkt. |
| K4-2 | Drei Fragen und Antworten umformuliert. |
| K4-3 | Satz als Entfaltung der Definition ausgewiesen. |
