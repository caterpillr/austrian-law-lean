---
titel: Bgld. IAG § 29 Abs 1 Z 5a straft nach § 12a, den es seit 30. Dezember 2025 nicht mehr gibt
bestimmung: § 29 Abs 1 Z 5a Burgenländisches IPPC-Anlagen-, SEVESO III-Betriebe- und Umweltinformationsgesetz (Bgld. IAG), Strafe für Bau oder Betrieb ohne Bewilligung nach § 12a
art: Verweis auf eine aufgehobene Stelle
issue: 1558
modul: AustrianLawLean/BgldIPPC/Strafen.lean
kurz: Der Abschnitt über Energieeffizienz samt § 12a ist entfallen. Die Strafbestimmung nennt § 12a weiter.
---

## Wortlaut

> § 29 Abs 1 Z 5a (`LBG40023575`): „entgegen § 12a ohne die dafür erforderliche Bewilligung eine neue Anlage errichtet oder betreibt sowie eine bestehende Anlage erheblich modernisiert oder betreibt;“

> § 33 Abs 10 (`LBG40028926`): „Das Inhaltsverzeichnis und § 33 Abs. 7, 8 und 9 in der Fassung des Gesetzes LGBl. Nr. 105/2025 treten mit dem der Kundmachung folgenden Tag in Kraft; gleichzeitig entfällt der 2a. Abschnitt samt § 12a.“

## Fassungsgeschichte

* **Bis zum Entfall:** § 12a (`LBG40022477`) verlangte für bestimmte neue oder erheblich modernisierte Anlagen eine Bewilligung mit Kosten-Nutzen-Analyse.
* **LGBl. Nr. 105/2025:** § 12a entfällt, nach der RIS-Angabe zu § 33 mit 30. Dezember 2025. § 29 blieb unverändert.

## Was ungereimt ist

Z 5a bestraft den Verstoß gegen eine Bewilligungspflicht, die es nicht mehr gibt. Für neue Taten geht die Ziffer ins Leere. Offen ist, ob sie für frühere Taten noch gebraucht wird: Entschieden würde nach dem Entfall, und § 1 Abs 2 VStG verlangt einen Günstigkeitsvergleich.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung dazu nicht gefunden.

## Was das Modell tut

`BgldIPPC.Strafen.strafeZ5a` antwortet mit `offen`, wenn der Tatbestand feststeht (`bgld_z5a_offen`). Issue #1558.
