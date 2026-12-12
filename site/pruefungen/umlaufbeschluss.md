<!-- ABSCHNITT einleitung -->
Ein erfundener Umlaufbeschluss einer Eigentümergemeinschaft, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei
allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei;
ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung gilt dem § 24 WEG 2002 (schriftlicher Beschluss ohne Versammlung) in der Fassung, die das Modul nennt, samt den
Rechtssätzen RS0108769 und RS0112201 des OGH. Sie sagt nicht „gültig“ oder „ungültig“, sondern was das Gesetz an den Mangel
knüpft: Fehlt einem Wohnungseigentümer die Gelegenheit zur Äußerung, ist der Beschluss noch nicht wirksam; sonst machen
Mängel ihn anfechtbar, binnen eines Monats ab Anschlag. Der Bericht nennt je Mangel die Norm mit RIS-Dokumentnummer, die
Rechtsfolge und die Frist, und das Ende der Anfechtungsfrist als Datum.

<!-- ABSCHNITT formular_text -->
Die Hausverwaltung der Eigentümergemeinschaft Mustergasse 12 (erfunden) schickt einen „knappen“ Vorschlag zur Erhöhung der
Rücklage und schlägt das Ergebnis an:

<!-- ABSCHNITT lean_text -->
Geprüft wird nicht der Text, sondern dieser Wert (`UmlaufEntwurf`). Die Übersetzung vom Text in den Wert ist von Hand gemacht
und gehört zum Modell; dass beide dasselbe sagen, hält kein Satz fest, die Ausgabe zeigt es. Der Wert hat Anteile, Stimmen, Vertretungen, Anschlag und die Angaben
der Bekanntmachung. `beispielEntwurf` ist das Muster mit den Fehlern aus dem Text. Der Satz `beispiel_entwurf_maengel` hält
die sechs Mängel fest.

<!-- ABSCHNITT bericht_1 -->
Sechs Mängel nach § 24 Abs 2, 4 und 5 WEG. Das Ende der Frist, das der Bericht ausrechnet (dritte Zeile), weicht von dem
im Text des Beschlusses genannten ab; deshalb der sechste Mangel.

<!-- ABSCHNITT bericht_2 -->
Das Musterdokument besteht die Prüfung; der Bericht nennt das Ende der Anfechtungsfrist.

<!-- ABSCHNITT bericht_3 -->
Hat auch nur ein Wohnungseigentümer noch keine Gelegenheit zur Äußerung bekommen, ist der Beschluss noch nicht wirksam
(§ 24 Abs 1 Satz 2 WEG, OGH RS0108769), gleichgültig wie die Abstimmung ausgegangen ist. Die Einschränkung, die sich nach
dem Gesetzestext aus Abs 6 ergibt, bildet das Modell nicht ab.

<!-- ABSCHNITT bericht_4 -->
Ohne Anschlag im Haus gibt es kein Fristende: Die Frist des § 24 Abs 6 WEG beginnt nicht zu laufen (der Bericht sagt es in der
dritten Zeile und beim Mangel). Der Satz `ohne_anschlag_keine_frist` gilt für jeden Entwurf.

<!-- ABSCHNITT bericht_5 -->
Die übrigen drei Mängel des Prüfers (Satz `beispiel_uebrige_maengel`): Ein Stimmrechtsausschluss in eigener Sache (§ 24 Abs 3 WEG) wurde
missachtet, der Beschluss wurde nicht übersandt, und die Bekanntmachung nennt den Tag des Anschlags nicht (§ 24 Abs 5 WEG). Zusammen mit den Berichten oben kommt jede
Art von Mangel einmal vor.

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Umlaufbeschluss` importiert, `musterUmlaufbeschluss` mit
`{ musterUmlaufbeschluss with … }` abwandelt und `bericht` aufruft. Die Sätze am Ende von `Pruefungen/Umlaufbeschluss.lean`
gelten dagegen für **jeden** Entwurf, etwa dass ohne Gelegenheit für alle kein Beschluss ordnungsgemäß ist
(`ohne_gelegenheit_nie_ordnungsgemaess`) und dass ohne Anschlag keine Frist läuft (`ohne_anschlag_keine_frist`).
