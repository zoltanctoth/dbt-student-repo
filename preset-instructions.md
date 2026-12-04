# Preset Instructions

## SQLAlchemy URL
```
snowflake://preset@eeesmxi-dsb10126/AIRBNB?role=REPORTER&warehouse=COMPUTE_WH
```

## Security JSON
```json
{
    "auth_method": "keypair",
    "auth_params": {
        "privatekey_body": "-----BEGIN ENCRYPTED PRIVATE KEY-----\nMIIFNTBfBgkqhkiG9w0BBQ0wUjAxBgkqhkiG9w0BBQwwJAQQ75UaJ6gYoXWM1geF\nhav0lQICCAAwDAYIKoZIhvcNAgkFADAdBglghkgBZQMEASoEEGdEsUobtbSApnzT\n5KsTAAEEggTQB0NM5yg1H+oUfe74vJ9S2iik4bppnHdfs2N8lJNx4hf7iRkfutTW\nWmUVvf0G1pKFBQ59n6p4Xj0GnHnfXK31kf1L8Rcz7zkPeWBt4LOJdR04rF/KZAb0\nKRmtVczy0Z2HPISZmwOADnURjGiWHB/3gYaFeHJYe3reKbu2PgN6raUeKplkKrwX\n/59VOLbs0vvBR2ZvdcYX2p5zphfesbedl8hB4r4Ge8vHIXSJYuHPw7Oz5rWHkGyx\nD6Z/t4SjMhWTEIrs2ubmqrhR2IdV9UBu+esVl2DZap202s5qmDkyF1PMDFfBqhJJ\nFcrMN0//B5edJAfsVELeY146et4MGmGiSyEzy2gy6c+wILIqtwdQvAYfC6wwRV9I\nKgcjv2MKJ5ROCKJYjB4ThTcw73Fr1jjog5QlUcfgGIkdOxWQdszwPkpT92JMsmMD\n/9G3ujba8Xzd94E4uj1od241fS8gb5YwM5+uI7F43Hv6wkgK9xp4umbkrxomHMmK\nbWIoqKGwk1Y+G/Zi/zbADFr3WQoreOsb9nHo7Vki6+HpduSAkCK4qKNMXTaWgQGX\nIFTzCFQOOYNTEPvYNtui0pDlTuar7RNwzy2yHw0FGaFmiNsCnokorFVSmSjQ/yXj\n2rIsluFQBX/q6ZJMuqikez7Y3fbWFWVLyfxH+wCUwmJxL8bx/vnW5lfy+beTmhvQ\nR8+dHugst01XGnbEQjijGlLlZqJ+pbhn3qm9TCU8b1DlltP4BtKafcUP9koBA5m/\nSpjwHlWsILZPZlUsiRRcJhoFB1kSUg/7cEtkFcNt8798jFN9GUq3SGglcVuRzZti\ncd6g5JQGOe5jnO6dxJLcOXXcEpxxIn/O3QMlvKFnTSGdCYZWaacXk8nu2pj/PC++\ni+iIEa00rIWJzHFi43occvOgwDbvO1GCPoBu6r5Vjd8GiQsNPHwLRwNXcqkgIp09\nBBqhIf55ETqAduJTNoxXEoIfbOVUp0nFgyx9dgV+8Q9IZQjKVvWyAAXt4PYKmqSi\nGE46DLyTkLSHYqtQmRBhT3tS4QfgVobeAxieLmVqx8NGpYarStvmt34Ixv8+fPAy\na9+9yiWCOfS6AextaFw2iQRNNns1nAaCtmcndTJFbtv0jpCKmxd/0syO4fgv+diu\nNijMF9DmplPbyqpCJQR3XAURnknFcY/9xaB/VkabUECYhl8+TvpWwPJdPKFP1e3k\nazzDO4U1H2cAR5sVMGAZFNslLV/TCfxDOg2rJRGz+FZKG91rqaa2m3pd+/T4hzok\nhCMnTvmeSEpMuLdEqftc4xzljLUqZkR1tU9JnQY9K8gUiKJHu89xz1+ci+KfJgLw\nRTAZ3X6IdWMJq6mYFu/I0ofHAQruVry5NY8uF9dzRWzdr0oHEjbce+TdsEdee4AT\nzqC7gDncSTK4a3YY051ODDTWbHdJtowJhrV5WEF7gPLt3f38pM23XcIfEDX7EMJ1\nqBHyCo0ni38cOBtXumXxZrLPwSx6lHkdu1/EdXEoryXfjjuaVk4kL64fPcVP12nm\nX9QND10LAnuMFRUZ+PQfkkglXNB7WDdbt0QHSzXYOmHhZ9uuLOZBo4gyd1HSwDgQ\nuC5Uvh+VBY1SjmWX8L6FJn2o8tCoVv3EqUEXdg/XygyIxGvJ5IX01Ww=\n-----END ENCRYPTED PRIVATE KEY-----\n",
        "privatekey_pass": "q"
    }
}
```

## Instructions
1. Use the SQLAlchemy URL above to connect to your Snowflake database
2. Use the Security JSON configuration for authentication
3. The private key is already formatted with escaped newlines for direct use
