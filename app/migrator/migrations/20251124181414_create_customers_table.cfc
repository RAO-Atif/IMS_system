/*
  |----------------------------------------------------------------------------------------------|
	| Parameter  | Required | Type    | Default | Description                                      |
  |----------------------------------------------------------------------------------------------|
	| name       | Yes      | string  |         | table name, in pluralized form                   |
	| force      | No       | boolean | false   | drop existing table of same name before creating |
	| id         | No       | boolean | true    | if false, defines a table with no primary key    |
	| primaryKey | No       | string  | id      | overrides default primary key name               |
  |----------------------------------------------------------------------------------------------|

    EXAMPLE:
      t = createTable(name='employees', force=false, id=true, primaryKey='empId');
			t.string(columnNames='firstName,lastName', default='', allowNull=true, limit='255');
			t.text(columnNames='bio', default='', allowNull=true);
			t.timestamps();
			t.create();
*/
component extends="wheels.migrator.Migration" hint="Migration: create_customers_table" {

	function up() {
		transaction {
			try {
				t = createTable(name = 'customers', force='false', id='true', primaryKey='id');
				t.string(columnNames='name', default='', allowNull=true, limit='255');
				t.string(columnNames='email', default='', allowNull=true, limit='255');
				t.string(columnNames='phone', default='', allowNull=true, limit='255');
				t.string(columnNames='address', default='', allowNull=true, limit='255');
				t.string(columnNames='customer_type', default='', allowNull=true, limit='255');
				t.boolean(columnNames='is_active', default='', allowNull=true);
				t.timestamps();
				t.create();
			} catch (any e) {
				local.exception = e;
			}

			if (StructKeyExists(local, "exception")) {
				transaction action="rollback";
				Throw(errorCode = "1", detail = local.exception.detail, message = local.exception.message, type = "any");
			} else {
				transaction action="commit";
			}
		}
	}

	function down() {
		transaction {
			try {
				dropTable('customers');
			} catch (any e) {
				local.exception = e;
			}

			if (StructKeyExists(local, "exception")) {
				transaction action="rollback";
				Throw(errorCode = "1", detail = local.exception.detail, message = local.exception.message, type = "any");
			} else {
				transaction action="commit";
			}
		}
	}

}
